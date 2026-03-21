From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Sat, 21 Mar 2026 18:34:24 +0000
Message-ID: <491912.rc2969949029@nixpkgs.nixlore.dev>
In-Reply-To: <491912.patch.7396644aee51@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev> <491912.patch.7396644aee51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#discussion_r2969949029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xwiki.nix b/nixos/tests/xwiki.nix
> @@ -0,0 +1,51 @@
> [...]
> +    services.tomcat.port = 8080;
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("tomcat.service")
> +    machine.wait_for_open_port(8080)
> +    print(machine.succeed("curl -sS --connect-timeout 5 --max-time 180 -D /tmp/xwiki-headers.txt -o /tmp/xwiki-body.html http://localhost:8080/ || true"))

```suggestion
    print(machine.succeed("curl -sS --connect-timeout 5 --max-time 180 -D /tmp/xwiki-headers.txt -o /tmp/xwiki-body.html http://localhost:8080/"))
```

Why does it have a max time of 180?
