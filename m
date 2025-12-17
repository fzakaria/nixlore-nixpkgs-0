From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Wed, 17 Dec 2025 15:53:59 +0000
Message-ID: <466747.rc2627614030@nixpkgs.nixlore.dev>
In-Reply-To: <466747.r3588411789@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev> <466747.r3588411789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2627614030
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit_manage.nix b/nixos/modules/services/torrent/qbit_manage.nix
> @@ -0,0 +1,583 @@
> [...]
> +              };
> +            });
> +          };
> +        };
> +      });
> +    };
> +
> +    commands = mkOption {

`extraArgs` is an commonly used pattern for these kinds of options. See: https://search.nixos.org/options?channel=25.11&query=extraArgs, and e.g. https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/web-apps/whoami.nix for an implementation. This also removes the need for many 
```
++ optionals cfg.flag [
                "--some-flag"
     ]
```
blocks and leaves space for the user to define a flag not yet defined in the service definition. For important/required flags it does make sense to define the option. E.g. for `host` and `port`.
