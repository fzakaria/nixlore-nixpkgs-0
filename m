From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu{-primehack}: add update regex to the variants
Date: Sat, 28 Nov 2026 02:22:20 +0000
Message-ID: <593017.rc4725045475@nixpkgs.nixlore.dev>
In-Reply-To: <593017.patch.c351359d0d48@nixpkgs.nixlore.dev>
References: <593017@nixpkgs.nixlore.dev> <593017.patch.c351359d0d48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593017#discussion_r4725045475
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
> @@ -291,12 +295,11 @@ stdenv.mkDerivation (
> [...]
> -          "([0-9]+[a-z]*)"
> -        ];
> -      };
> +      updateScript = nix-update-script (
> +        lib.optionalAttrs (variantInfo ? updateScriptArgs) {
> +          extraArgs = variantInfo.updateScriptArgs;
> +        }
> +      );

This looks bad IMO. Would've been better to do something like this:
`extraArgs = variantInfo.updateScriptArgs or []`
