From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: 10.0-unstable-2025-12-11 -> 10.0.0-rc1
Date: Thu, 15 Oct 2026 23:03:21 +0000
Message-ID: <574517.rc4289149556@nixpkgs.nixlore.dev>
In-Reply-To: <574517.patch.c6e495815103@nixpkgs.nixlore.dev>
References: <574517@nixpkgs.nixlore.dev> <574517.patch.c6e495815103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574517#discussion_r4289149556
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -245,14 +234,12 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      substituteInPlace Modules/Core/Wrappers/SWIG/src/python/CMakeLists.txt \
>        --replace-fail ''\'''${ITK_INCLUDE_DIRS}' "${otb-itk}/include/ITK-${itkMajorMinorVersion}"

```suggestion
      --replace-fail \
        ''\'''${ITK_INCLUDE_DIRS}' \
        "${lib.getInclude otb-itk}/include/ITK-${itkMajorMinorVersion}"
```
