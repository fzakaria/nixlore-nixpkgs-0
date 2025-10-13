From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.3
Date: Mon, 13 Oct 2025 15:18:07 +0000
Message-ID: <443247.rc2426647989@nixpkgs.nixlore.dev>
In-Reply-To: <443247.patch.34f24a429e19@nixpkgs.nixlore.dev>
References: <443247@nixpkgs.nixlore.dev> <443247.patch.34f24a429e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443247#discussion_r2426647989
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
> @@ -89,15 +90,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      substituteInPlace scripts/create_bundle.sh \
>        --replace-fail target/mac/ $out/Applications/ \
> -      --replace-fail /bin/echo ${coreutils}/bin/echo
> +      --replace-fail /bin/echo ${coreutils}/bin/echo \
> +      --replace-fail "target/aarch64-apple-darwin/release/espanso target/x86_64-apple-darwin/release/espanso" "${placeholder "out"}/bin/espanso"
>      patchShebangs scripts/create_bundle.sh
>      substituteInPlace espanso/src/res/macos/Info.plist \
>        --replace-fail "<string>espanso</string>" "<string>${placeholder "out"}/Applications/Espanso.app/Contents/MacOS/espanso</string>"

This seems to be what is the main culprit WRT launch failure. See suggested diff below.
