From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Fri, 13 Nov 2026 10:14:39 +0000
Message-ID: <585531.rc4562089425@nixpkgs.nixlore.dev>
In-Reply-To: <585531.rc4548855210@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev> <585531.rc4548855210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#discussion_r4562089425
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
> @@ -107,19 +110,31 @@ let
> [...]
> +          multicharge
> +          dftd4
> +          simple-dftd3
> +          ;
> +      }).overrideAttrs
> +        (_: {
> +          # ddX and trexio don't provide CMake config files
> +          cmakeFlags = [

In this case it matters not. It overrides all flags originally set in the tblite package. I could also extend them over the old flags, but that would result in some funny pairs of `-DTBLITE_WITH_DDX=ON -DTBLITE_WITH_DDX=OFF`.
