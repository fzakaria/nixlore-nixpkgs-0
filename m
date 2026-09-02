From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 02 Sep 2026 02:56:07 +0000
Message-ID: <557896.rc3910303533@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3899888951@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3899888951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3910303533
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mask/package.nix b/pkgs/by-name/ma/mask/package.nix
> @@ -37,11 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      python3
>      ruby
> -  ];
> -
> -  checkFlags = [
> -    # requires swift which currently fails to build
> -    "--skip=swift"
> +    swift

I wouldn’t consider updating package metadata outside of the Swift toolchain to be in scope for this PR. The primary purpose of the cleanups is to let me deprecate the old names. The secondary is to demonstrate preferred patterns for building Swift (i.e., using a default `stdenv` instead of `swiftPackages.stdenv`).
