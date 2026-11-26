From: "TheKK" <TheKK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Thu, 26 Nov 2026 18:36:33 +0000
Message-ID: <593451.rc4712283252@nixpkgs.nixlore.dev>
In-Reply-To: <593451.rc4710693744@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev> <593451.rc4710693744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451#discussion_r4712283252
X-GitHub-Login: TheKK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -106,6 +106,13 @@ stdenv.mkDerivation {
>          '#include "itkSingletonMacro.h"' \
>          '#include "itkSingletonMacro.h"
>          #include <cstdint>'
> +  ''
> +  + lib.optionalString enablePython ''
> +    # change python 2 API macro since swig removes them in v4.5.0.

sure, I've mentioned it in the new commit
