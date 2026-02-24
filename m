From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/initrd: refactor `secrets` option into `secretPaths` and `extraSecretsHook`
Date: Tue, 24 Feb 2026 20:06:48 +0000
Message-ID: <493445.rc2849299202@nixpkgs.nixlore.dev>
In-Reply-To: <493445.patch.21784300bdc7@nixpkgs.nixlore.dev>
References: <493445@nixpkgs.nixlore.dev> <493445.patch.21784300bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493445#discussion_r2849299202
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -650,21 +656,113 @@ in
> [...]
> +                '';
> +              };
> +            };
> +
> +            config = {
> +              generateSecretCommand = lib.mkIf (config.source != null) (
> +                pkgs.writeShellScript "copy-secret" ''
> +                  cp -Lr ${config.source} "$1"

```suggestion
                  cp -Lr ${config.source} "$out"
```
