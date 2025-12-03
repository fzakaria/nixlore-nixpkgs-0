From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Wed, 03 Dec 2025 12:41:36 +0000
Message-ID: <461327.c3606677171@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3606677171
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just added the ability to filter services and disable systemd monitoring. Following those commits : [henrygd/beszel@f64478b](https://github.com/henrygd/beszel/commit/f64478b75e5fdf48468be4b45c93917979a5b08f) [henrygd/beszel@ca49889](https://github.com/henrygd/beszel/commit/ca4988951fddbaed37761614e2959b3f389b1552)

Disabling systems with a env var would be neat. We can build upon this and document it and even install the `messagebus` package depnding on it.
```nix
    environment = lib.mkOption {
      type = lib.types.submodule {
        freeformType = with lib.types; attrsOf str;
        options = {
          SKIP_SYSTEMD = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = ''
              Skip systemd tracking and its setup in NixOS.
            '';
          };
        };
      };
      default = { };
      description = ''
        Environment variables for configuring the beszel-agent service.
        This field will end up public in /nix/store, for secret values (such as `KEY`) use `environmentFile`.

        See <https://www.beszel.dev/guide/environment-variables#agent> for available options.
      '';
    };

```
Then we could even add `messagebus` depending on `cfg.environment.SKIP_SYSTEMD` (inverted logic!).
