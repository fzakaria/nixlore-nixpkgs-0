From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river{,-classic}: mark aarch64-linux as a badPlatform
Date: Sat, 18 Jul 2026 22:56:26 +0000
Message-ID: <543338.rc3609350833@nixpkgs.nixlore.dev>
In-Reply-To: <543338.patch.19a52e1c29c2@nixpkgs.nixlore.dev>
References: <543338@nixpkgs.nixlore.dev> <543338.patch.19a52e1c29c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543338#discussion_r3609350833
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-classic/package.nix b/pkgs/by-name/ri/river-classic/package.nix
> @@ -104,5 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
>        rodrgz
>      ];
>      platforms = lib.platforms.linux;
> +    # Runs out of memory (using > 100GiB) while building.
> +    broken = stdenv.hostPlatform.isAarch64;

```suggestion
    badPlatforms = [
      # Runs out of memory (using > 100GiB) while building
      "aarch64-linux"
    ];
```
