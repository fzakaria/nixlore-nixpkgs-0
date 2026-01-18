From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: fix some pkgsCross.ucrt64 packages
Date: Sun, 18 Jan 2026 00:27:15 +0000
Message-ID: <481185.rc2701888008@nixpkgs.nixlore.dev>
In-Reply-To: <481185.patch.35dd3a3a2a29@nixpkgs.nixlore.dev>
References: <481185@nixpkgs.nixlore.dev> <481185.patch.35dd3a3a2a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481185#discussion_r2701888008
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
> @@ -8,11 +8,9 @@ with haskellLib;
>  
>  (self: super: {
>    # cabal2nix doesn't properly add dependencies conditional on os(windows)
> -  network =
> -    if pkgs.stdenv.hostPlatform.isWindows then

No clue why I did it this way, when this whole file is already only evaluated if `isWindows`
