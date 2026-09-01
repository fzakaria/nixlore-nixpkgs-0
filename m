From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextpnr: Update to 0.11.1 and add support for nexus and gatemate
Date: Tue, 01 Sep 2026 23:47:30 +0000
Message-ID: <557828.rc3909466451@nixpkgs.nixlore.dev>
In-Reply-To: <557828.patch.5414d6db3541@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev> <557828.patch.5414d6db3541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828#discussion_r3909466451
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3942,7 +3942,7 @@ with pkgs;
>    buildNimSbom = callPackage ../build-support/build-nim-sbom.nix { };
>    nimOverrides = callPackage ./nim-overrides.nix { };
>  
> -  nextpnrWithGui = libsForQt5.callPackage ../by-name/ne/nextpnr/package.nix {
> +  nextpnrWithGui = qt6Packages.callPackage ../by-name/ne/nextpnr/package.nix {

Just use `callPackage` and call, e.g., `qt6.qtbase` instead of `qtbase` everywhere, see #180841.
