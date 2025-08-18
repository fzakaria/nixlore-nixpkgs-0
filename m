From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build of different packages with gcc-15
Date: Mon, 18 Aug 2025 19:07:28 +0000
Message-ID: <434728.rc2283213989@nixpkgs.nixlore.dev>
In-Reply-To: <434728.patch.f96dd2fe5249@nixpkgs.nixlore.dev>
References: <434728@nixpkgs.nixlore.dev> <434728.patch.f96dd2fe5249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434728#discussion_r2283213989
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woff2/package.nix b/pkgs/by-name/wo/woff2/package.nix
> @@ -44,6 +44,10 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      # without this binaries only get built if shared libs are disable
>      sed 's@^if (NOT BUILD_SHARED_LIBS)$@if (TRUE)@g' -i CMakeLists.txt
> +
> +    # gcc=15 reshuffled c++ headers, and the code that assumed that some
> +    # headers include some others broke.
> +    sed -i '1 i#include <cstdint>' include/woff2/output.h

Another option is to apply https://patch-diff.githubusercontent.com/raw/google/woff2/pull/176.patch
