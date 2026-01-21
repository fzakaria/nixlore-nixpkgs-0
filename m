From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 21 Jan 2026 21:34:51 +0000
Message-ID: <477789.rc2714422899@nixpkgs.nixlore.dev>
In-Reply-To: <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.patch.a83ae395d5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2714422899
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -88,63 +90,74 @@ stdenv.mkDerivation rec {
> [...]
> -    patchShebangs --build etc/find_messages.py
> -    # Disable two tests that are failing curently.
> -    sed 's/^.*partition_gcd/# \0/g' -i src/par/test/CMakeLists.txt
> -    # fix build with gcc15
> +    patchShebangs etc/
> +
> +    # Removing to force usage of Nix provided lemon
> +    rm -rf src/lemon

Isn't there a simpler `USE_SYSTEM_LEMON` cmake flag for this?
