From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Sun, 05 Oct 2025 04:09:44 +0000
Message-ID: <440513.rc2404264354@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2404264354
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/instance-options.nix b/nixos/modules/services/web-servers/gunicorn/instance-options.nix
> @@ -0,0 +1,112 @@
> [...]
> +        Defaults to the one exposed by the WSGI application package.
> +      '';
> +    };
> +
> +    app.module = lib.mkOption {
> +      type = lib.types.str;
> +      default = config.app.package.wsgiModule;
> +      defaultText = lib.literalExpression "services.gunicorn.instances.<name>.app.package.wsgiModule";

Is this assuming that the package sets `passthru.wsgiModule`? If so, it might be a good addition to the `description`.
```suggestion
      defaultText = lib.literalExpression "config.services.gunicorn.instances.<name>.app.package.wsgiModule";
```
