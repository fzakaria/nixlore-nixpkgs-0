From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: correct build inputs
Date: Mon, 08 Dec 2025 10:54:36 +0000
Message-ID: <468921.rc2598137193@nixpkgs.nixlore.dev>
In-Reply-To: <468921.rc2597974387@nixpkgs.nixlore.dev>
References: <468921@nixpkgs.nixlore.dev> <468921.rc2597974387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468921#discussion_r2598137193
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -30,12 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      autoreconfHook
>      pkg-config
> +    libgcrypt

Setting configureFlags didn't work. The error occurs during the autoreconf phase.
``` console
configure.ac:199: warning: macro 'AM_PATH_LIBGCRYPT' not found in library
autoreconf: running: /nix/store/0a184ki65w8ra3qmn2qc8clamfjmxdfz-autoconf-2.72/bin/autoconf --force
configure.ac:199: error: possibly undefined macro: AM_PATH_LIBGCRYPT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure.ac:202: error: possibly undefined macro: AC_MSG_ERROR
configure.ac:204: error: possibly undefined macro: AC_MSG_WARN
autoreconf: error: /nix/store/0a184ki65w8ra3qmn2qc8clamfjmxdfz-autoconf-2.72/bin/autoconf failed with exit status: 1
```
