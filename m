From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Fri, 10 Oct 2025 01:13:31 +0000
Message-ID: <440513.rc2418285662@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2418285662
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
> +    process.extraArgs = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.str;
> +      default = { };
> +      description = "Extra command line arguments to pass to gunicorn.";
> +    };

It would be much better if we could verify the correctness of the configuration at build time.

The `nativeBuildInputs` of the config file should have access to the outer `cfg.package`, could you either merge the files back or pass it it as a function arg outside the submodule?
```suggestion
  name,
  config,
  lib,
  pkgs,
  ...
}:
let
  format = pkgs.formats.pythonVars { };
in
{
  options = {
    app.package = lib.mkOption {
      type = lib.types.package;
      description = "Package of the WSGI Python application.";
    };

    app.python = lib.mkOption {
      type = lib.types.package;
      default = config.app.package.python;
      defaultText = lib.literalExpression "config.services.gunicorn.instances.<name>.app.package.python";
      description = ''
        Python interpreter package to use.
        Defaults to the one exposed by the WSGI application package
        through its `passthru.python` attribute, if it is defined.
      '';
    };

    app.module = lib.mkOption {
      type = lib.types.str;
      default = config.app.package.wsgiModule;
      defaultText = lib.literalExpression "config.services.gunicorn.instances.<name>.app.package.wsgiModule";
      description = ''
        Module entry-point of the WSGI app.
        Defaults to the one exposed by the WSGI application package
        through its `passthru.wsgiModule` attribute, if it is defined.
      '';
    };

    app.settings = lib.mkOption {
      type = lib.types.submodule {
        freeformType = format.type;
      };
      default = { };
      description = "Extra command line arguments to pass to gunicorn.";
    };
    
    process.settingsFile = lib.mkOption {
      type = lib.types.package;
      description = "Rendered module-specific gunicorn config file.";
      readOnly = true;
      default = (format.generate "${name}_gunicorn_config.py" config.app.settings).overrideAttrs (prev: {
        nativeBuildInputs = prev.nativeBuildInputs ++ [ pkgs.gunicorn ];
        
        doInstallCheck = true;
        installCheckPhase = ''
          gunicorn --check-config "$out"
        '';
      });
    };
```
