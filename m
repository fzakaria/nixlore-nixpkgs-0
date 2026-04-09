From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 3.1.12 -> 3.6.6
Date: Thu, 09 Apr 2026 15:11:53 +0000
Message-ID: <508116.rc3058813774@nixpkgs.nixlore.dev>
In-Reply-To: <508116.patch.ca0fd1f2e120@nixpkgs.nixlore.dev>
References: <508116@nixpkgs.nixlore.dev> <508116.patch.ca0fd1f2e120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508116#discussion_r3058813774
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
> @@ -54,10 +54,7 @@ stdenv.mkDerivation rec {
>      substituteInPlace application/src/main/java/nl/jixxed/eliteodysseymaterials/FXApplication.java \
>        --replace-fail 'versionPopup();' ""
>  
> -    for f in build.gradle */build.gradle; do
> -      substituteInPlace $f \
> -        --replace-fail 'vendor = JvmVendorSpec.AZUL' ""
> -    done
> +    substituteAllInPlace build.gradle bootstrap/build.gradle application/build.gradle --replace-fail 'vendor = JvmVendorSpec.AZUL' ""

`substituteAllInPlace` is for [`@varName@` substitution](https://nixos.org/manual/nixpkgs/unstable/#fun-substituteAll), we still need `substituteInPlace` here (it **does** replace all occurences)
