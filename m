From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of cabal-macosx
Date: Mon, 13 Oct 2025 11:41:10 +0000
Message-ID: <450870.rc2426085932@nixpkgs.nixlore.dev>
In-Reply-To: <450870.patch.72a9e526cca9@nixpkgs.nixlore.dev>
References: <450870@nixpkgs.nixlore.dev> <450870.patch.72a9e526cca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450870#discussion_r2426085932
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -124901,7 +124901,6 @@ self: {
>        license = lib.licenses.bsd3;
>        hydraPlatforms = lib.platforms.none;
>        mainProgram = "macosx-app";
> -      broken = true;

I think you manually adjusted the hackage-packages file here instead of running the script. This also needs to adjust `hydraPlatforms`, otherwise this won't show up as rebuild.

I ran the script and pushed the result.
