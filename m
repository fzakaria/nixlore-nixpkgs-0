From: "TheKK" <TheKK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Thu, 03 Dec 2026 07:53:04 +0000
Message-ID: <593451.rc4781510905@nixpkgs.nixlore.dev>
In-Reply-To: <593451.rc4776222891@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev> <593451.rc4776222891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451#discussion_r4781510905
X-GitHub-Login: TheKK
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

What do you think about this

```bash
    substituteInPlace ./Wrapping/Generators/Python/PyBase/pyBase.i \
      --replace-fail "PyInt_Check" "PyLong_Check" \
      --replace-fail "PyInt_AsLong" "PyLong_AsLong" \
      --replace-fail "PyInt_FromLong" "PyLong_FromLong"

    substituteInPlace
      ./Modules/Bridge/NumPy/include/itkPyBuffer.hxx \
      ./Modules/Bridge/NumPy/include/itkPyVectorContainer.hxx  \
      ./Modules/Bridge/NumPy/include/itkPyVnl.hxx \
      --replace-fail "PyInt_AsLong" "PyLong_AsLong"
```

or should I use `--replace-warn`/`--replace-quiet` to merge them into one substituteInPlace?
