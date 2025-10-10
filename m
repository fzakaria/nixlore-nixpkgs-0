From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Fri, 10 Oct 2025 00:44:00 +0000
Message-ID: <440513.rc2418254070@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2418254070
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/instance-options.nix b/nixos/modules/services/web-servers/gunicorn/instance-options.nix
> @@ -0,0 +1,114 @@
> [...]
> +      '';
> +    };
> +
> +    socket.mode = lib.mkOption {
> +      type = lib.types.nullOr lib.types.str;
> +      default = if config.socket.type == "unix" then "0600" else null;
> +      defaultText = lib.literalExpression ''
> +        if services.gunicorn.instances.<name>.socket.type == "unix" then "0600" else null

```suggestion
        if config.services.gunicorn.instances.<name>.socket.type == "unix" then "0600" else null
```
