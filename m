From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Fri, 18 Sep 2026 15:24:14 +0000
Message-ID: <495303.rc4048100048@nixpkgs.nixlore.dev>
In-Reply-To: <495303.patch.dea828c56967@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev> <495303.patch.dea828c56967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#discussion_r4048100048
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -366,6 +366,69 @@ let
> [...]
> +                    Linux group that must own the secret file.
> +                  '';
> +                  type = types.str;
> +                  default = cfg.group;
> +                  readOnly = true;
> +                };
> +              };
> +            };

I think you could factor this into the following, relying on option merging to do the combining.
Basically "somewhere/secret-input.nix" contains the entire module except the `default`s and `defaultText`s in my suggestion:

```suggestion
            type = types.submodule {
              imports = [ ./somewhere/secret-input.nix ];
              option = {
                owner = mkOption {
                  default = cfg.user;
                  defaultText = literalExpression "services.stash.user";
                };
                group = mkOption {
                  default = cfg.group;
                  defaultText = literalExpression "services.stash.group";
                };
              };
            };
```
