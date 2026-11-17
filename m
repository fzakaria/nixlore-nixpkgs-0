From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: add macOS app bundle support
Date: Tue, 17 Nov 2026 20:59:37 +0000
Message-ID: <512801.rc4605719913@nixpkgs.nixlore.dev>
In-Reply-To: <512801.rc3408614315@nixpkgs.nixlore.dev>
References: <512801@nixpkgs.nixlore.dev> <512801.rc3408614315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512801#discussion_r4605719913
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -122,6 +119,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    appDir="$out/Applications/Papers.app/Contents"
> +
> +    mkdir -p "$appDir"/{MacOS,Resources}
> +
> +    install -Dm444 "$NIX_BUILD_TOP/$sourceRoot/build-aux/macos/Info.plist" "$appDir/Info.plist"
> +    install -Dm444 "$NIX_BUILD_TOP/$sourceRoot/build-aux/macos/Papers.icns" "$appDir/Resources/Papers.icns"

it is NOT bad, thank you
