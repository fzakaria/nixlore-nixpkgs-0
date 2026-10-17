From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 18:10:15 +0000
Message-ID: <574002.rc4303870902@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.a74ab7b7ec59@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.a74ab7b7ec59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4303870902
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
> @@ -81,37 +92,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
> +      --replace-fail '@dev@' "''${!outputDev}" \
> +      --replace-fail '@swiftPlatform@' ${swiftPlatform}
> +
> +    moveToOutput lib/swift/${swiftPlatform} "''${!outputDev}"
> +
> +    # In spite of fixUnhelpfulCmakeRpathsHook, CMake still strips the ICU rpath.
> +    patchelf "$out/lib/libFoundationInternationalization.so" \

Should it still be guarded with !isStatic?
