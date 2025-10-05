From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Sun, 05 Oct 2025 04:11:15 +0000
Message-ID: <440513.rc2404264928@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2404264928
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/instance-options.nix b/nixos/modules/services/web-servers/gunicorn/instance-options.nix
> @@ -0,0 +1,112 @@
> [...]
> +      type = lib.types.package;
> +      description = "Package of the WSGI Python application.";
> +    };
> +
> +    app.python = lib.mkOption {
> +      type = lib.types.package;
> +      default = config.app.package.python;
> +      defaultText = lib.literalExpression "services.gunicorn.instances.<name>.app.package.python";

See other comment about `passthru.wsgiModule`, goes for this one as well.
```suggestion
      defaultText = lib.literalExpression "config.services.gunicorn.instances.<name>.app.package.python";
```
