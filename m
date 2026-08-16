From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter.buildFlutterApplication: add macOS support
Date: Sun, 16 Aug 2026 15:54:24 +0000
Message-ID: <553314.rc3792157464@nixpkgs.nixlore.dev>
In-Reply-To: <553314.patch.a112c74f2a6f@nixpkgs.nixlore.dev>
References: <553314@nixpkgs.nixlore.dev> <553314.patch.a112c74f2a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553314#discussion_r3792157464
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
> @@ -65,6 +69,10 @@ buildDartApplication.override { inherit dart; } {
>    nativeBuildInputs = [
>      git
>      which
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Provides plutil, referenced after the postPatch substitution.
> +    xcbuild

Could another package be used instead? It looks to me like `xcbuild` has been archived upstream for a long time. Maybe [swiftPackages.Foundation](https://search.nixos.org/packages?channel=unstable&query=plutil#show=swiftPackages.Foundation) could be used instead? If that's unsuitable, I also see [gnustep-base](https://search.nixos.org/packages?channel=unstable&query=plutil#show=gnustep-base) and [re-plistbuddy](https://search.nixos.org/packages?channel=unstable&query=plutil#show=re-plistbuddy).
