From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Thu, 22 Jan 2026 08:51:51 +0000
Message-ID: <477789.rc2715904766@nixpkgs.nixlore.dev>
In-Reply-To: <477789.rc2714422899@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.rc2714422899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2715904766
X-GitHub-Login: gonsolo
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

I had a deep look into the source of openroad and its build system and I used a combination of
```
nix develop .#openroad
unpackPhase
cd source
patchPhase
cmakeConfigurePhase
grep -r lemon build/CMakeCache.txt
```
to make sure that the Nix package was used.
It seems that upstream switched to
```
find_package(LEMON NAMES LEMON lemon REQUIRED)
```
So I removed this.
