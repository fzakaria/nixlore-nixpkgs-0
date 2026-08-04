From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nginxModules: upgrade to derivations
Date: Tue, 04 Aug 2026 20:32:21 +0000
Message-ID: <545717.c5184288749@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717#issuecomment-5184288749
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nginxModules.aliases.modsecurity-nginx` is an odd alias: it works in `nginxModules`, but not in `nginxModules.aliases.modsecurity-nginx`. My eval traverser chokes on it as:

```
$ nix-instantiate -A nginxModules.aliases.modsecurity-nginx
error: attribute 'modsecurity' missing
       at /home/slyfox/dev/git/nixpkgs-master/pkgs/servers/http/nginx/modules/aliases.nix:10:23:
            9|   http_proxy_connect_module_v25 = throw "http_proxy_connect_module_v25 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
           10|   modsecurity-nginx = self.modsecurity;
             |                       ^
           11|   naxsi = throw "naxsi was removed because the build was broken & the repo is archived"; # Added 2026-08-02
```

Is there a nice way to make it evaluate to something reasonable?
