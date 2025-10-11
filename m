From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] swiftPackages.*: 5.8 -> 5.10.1
Date: Sat, 11 Oct 2025 21:35:49 +0000
Message-ID: <447292.rc2423142795@nixpkgs.nixlore.dev>
In-Reply-To: <447292.rc2423128314@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev> <447292.rc2423128314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292#discussion_r2423142795
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -314,7 +314,12 @@ let
> [...]
>      name = "swift-crypto";
> -    src = generated.sources.swift-crypto;
> +    src = fetchgit {
> +      url = "https://github.com/apple/swift-crypto.git";
> +      rev = "95ba0316a9b733e92bb6b071255ff46263bbe7dc"; # 3.15.1, as opposed to the pinned version of 3.0.0
> +      sha256 = "sha256-RzoUBx4l12v0ZamSIAEpHHCRQXxJkXJCwVBEj7Qwg9I=";
> +      fetchSubmodules = true;
> +    };

Thanks. I'm... not actually sure why I defaulted to `fetchgit` instead of `fetchFromGitHub`. I think because that's how `swiftpm2nix` is implemented and I was matching it as closely as possible? But obviously that's because SPM deps can be off of GitHub, so I'll change it to `fetchFromGitHub` in this case
