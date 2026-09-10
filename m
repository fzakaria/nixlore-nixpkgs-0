From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.patchelf: disable -static for tests which need shared libs
Date: Thu, 10 Sep 2026 17:55:24 +0000
Message-ID: <515157.rc3981994712@nixpkgs.nixlore.dev>
In-Reply-To: <515157.rc3979777238@nixpkgs.nixlore.dev>
References: <515157@nixpkgs.nixlore.dev> <515157.rc3979777238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515157#discussion_r3981994712
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -27,6 +27,13 @@ stdenv.mkDerivation rec {
>    # fails 8 out of 24 tests, problems when loading libc.so.6
>    doCheck = stdenv.name == "stdenv-linux";
>  
> +  # Drop -static from pkgsStatic for the check phase, patchelf stays static
> +  # Test suite uses shared library fixtures
> +  # FIXME: rebuild avoidance, swap to optionalString in staging

has to be this way to land in master without a mass rebuild, followup PR trivially swaps to the more idiomatic optional string.
