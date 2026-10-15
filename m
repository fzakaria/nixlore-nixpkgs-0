From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Thu, 15 Oct 2026 09:34:53 +0000
Message-ID: <471466.c6189020567@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-6189020567
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on around 200 machines. This currently breaks when `services.nginx.recommendedProxySettings = true` and `services.nginx.virtualHosts.<vhost>.recommendedProxySettings = true`:
```
>> Problem: [proxy_set_header_redefinition] Nested "proxy_set_header" drops parent headers.
Description: "proxy_set_header" at a nested level replaces the whole set of headers inherited from parent levels.
Additional info: https://gixy.io/plugins/proxy_set_header_redefinition/
Reason: Headers declared in higher scopes `connection` are not sent to the upstream here.
Pseudo config:

proxy_set_header Connection ;

server {
        server_name testleona10.fe.dev.fcio.net;

        location / {
                proxy_set_header Host $host;
                proxy_set_header X-Real-IP $remote_addr;
                proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
                proxy_set_header X-Forwarded-Proto $scheme;
                proxy_set_header X-Forwarded-Host $host;
                proxy_set_header X-Forwarded-Server $hostname;
        }
}
```
---

Other failure cases (excerpt):

- https://gixy.io/plugins/proxy_pass_normalized/ is very common
- https://gixy.io/plugins/add_header_content_type/
- https://gixy.io/plugins/hash_without_default/ in a point where it's intentional (not for auth, but for redirects)
- https://gixy.io/plugins/return_bypasses_allow_deny/ in positions where it's not really that bad

<pre>
>> Problem: [return_bypasses_allow_deny] Return directive bypasses allow/deny restrictions in the same context.
Severity: HIGH
Description: The return directive is executed before allow/deny take effect in the same context. Serve the response from the content phase instead (try_files, proxy_pass, root/index); moving the return into a nam
ed location does not help.
Additional info: https://gixy.io/plugins/return_bypasses_allow_deny/
Reason: `allow`/`deny` do not restrict responses produced by `return` or by a redirecting `rewrite` in the same scope.
Pseudo config:

server {
    location /bin/ {
        return 404;
    }

    location /deployment/ {
        return 404;
    }

    location /wp-content/logs/ {
        return 404;
    }

    location /wp-content/uploads/fpm-healthcheck.php {
        return 404;

    allow 172.0.0.0/20;
    deny all;
}
</pre>

or
<pre>
    location ~ /wp-.* {
        return 403;
    }

    location ~* ^/(cache|configs|src|bin|vendor|include|nbproject|templates|templates_c) {
        return 404;
    }

    location ~* composer.json|composer.lock|package.json|package.lock|yarn.lock {
        deny all;
    }
    allow 172.0.0.0/20;
    allow 2a02::/48;
</pre>

---

I didn't see any internal failures or actual errors in the detection.

I think we need to

- Fix the `proxy_set_header_redefinition`
- Add the `worker_processes` option
- Add an option to bypass certain rules/checks

I can do the first two parts.
