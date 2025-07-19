From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haunt: adopt unmaintained package
Date: Sat, 19 Jul 2025 17:35:10 +0000
Message-ID: <426709.rc2217386210@nixpkgs.nixlore.dev>
In-Reply-To: <426709.rc2217383665@nixpkgs.nixlore.dev>
References: <426709@nixpkgs.nixlore.dev> <426709.rc2217383665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426709#discussion_r2217386210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haunt/package.nix b/pkgs/by-name/ha/haunt/package.nix
> @@ -42,9 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    passthru = {
> -    tests = {
> -      expectVersion = callPackage ./tests/001-test-version.nix { };

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#the-check-phase-ssec-check-phase

> It is highly recommended, for packages' sources that are not distributed with any tests, to at least use [versionCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#versioncheckhook) to test that the resulting executable is basically functional.

haunt comes with tests, but were disabled. so a basic `versionCheckHook` mechanism was put in place since there were no tests.
