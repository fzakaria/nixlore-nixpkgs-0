From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Fri, 04 Dec 2026 16:57:19 +0000
Message-ID: <593451.rc4802958674@nixpkgs.nixlore.dev>
In-Reply-To: <593451.rc4776222891@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev> <593451.rc4776222891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451#discussion_r4802958674
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -106,6 +106,23 @@ stdenv.mkDerivation {
>          '#include "itkSingletonMacro.h"' \
>          '#include "itkSingletonMacro.h"
>          #include <cstdint>'
> +  ''
> +  # swig v4.5.0 removed these Python 2 API macros, but upstream hasn't updated their code yet
> +  # see https://github.com/InsightSoftwareConsortium/ITK/issues/7238
> +  + lib.optionalString enablePython ''
> +    substituteInPlace Wrapping/Generators/Python/PyBase/pyBase.i \

Using replace-fail as shown would be perfect.
