From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sun, 02 Nov 2025 09:54:50 +0000
Message-ID: <455919.rc2484471026@nixpkgs.nixlore.dev>
In-Reply-To: <455919.rc2484373743@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.rc2484373743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2484471026
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -27,6 +32,22 @@ stdenv.mkDerivation rec {
> [...]
> +    export XDG_DOCUMENTS_DIR=$(mktemp -d)
> +
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required(VERSION 3.15)' \
> +      'cmake_minimum_required(VERSION 4.0)'
> +    substituteInPlace libs/libsamplerate/CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required(VERSION 3.1..3.18)' \
> +      'cmake_minimum_required(VERSION 4.0)'

What comment did you make? Also, since you are very involved in this now and you want to be a maintainer, please try to contact upstream about this.
