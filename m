From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 21 Jan 2026 12:55:44 +0000
Message-ID: <477789.rc2712459520@nixpkgs.nixlore.dev>
In-Reply-To: <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2712459520
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -88,54 +94,61 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
> -    patchShebangs --build etc/find_messages.py
> -    # Disable two tests that are failing curently.
> -    sed 's/^.*partition_gcd/# \0/g' -i src/par/test/CMakeLists.txt
> -    # fix build with gcc15
> +    patchShebangs etc/
> +    rm -rf src/lemon

Can you add a comment explaining why you are deleting this?
