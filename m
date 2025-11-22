From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmat-oss: fix build on darwin
Date: Sat, 22 Nov 2025 20:20:15 +0000
Message-ID: <463604.c3567019663@nixpkgs.nixlore.dev>
In-Reply-To: <463604@nixpkgs.nixlore.dev>
References: <463604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463604#issuecomment-3567019663
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @NixOS/darwin-core , how can we respect blas/lapack in buildInputs rather than adding magic BLA_PREFER_PKGCONFIG/CBLAS_INCLUDE_DIR

Upstream packages sometimes make assumptions that don’t hold in nixpkgs. Those have to be patched or worked around. You can [here][1] where hmat-oss is checking `/usr/local/lib`, `/usr/lib`, etc. The first would find blas in Homebrew (but only on Intel) while the second would find the headers in the SDK. To make it find the headers in nixpkgs, the path has to be overridden (in this case using `CBLAS_INCLUDE_DIR`).

Note that the blas headers are [removed][2] from the SDK in preference to using those packages from nixpkgs. This is true for a number of packages like that. Some are propagated automatically (when they’re normally part of libc on other platforms or required by Swift’s module setup), but most are not (because it would make them part of the Darwin bootstrap).

--

From what I can tell, hmat-oss was failing to build because the Accelerate framework is newer than it expects, which it supports instead of using blas on Darwin. The build is failing with the following errors.

```
0: error:
      'cblas_sdot' is deprecated: first deprecated in macOS 13.3 - An updated CBLAS interface
      supporting ILP64 is available. Please compile with -DACCELERATE_NEW_LAPACK to access the new
      headers and -DACCELERATE_LAPACK_ILP64 for ILP64 support. [-Werror,-Wdeprecated-declarations]
```

If I suppress the error with `-Wno-error=deprecated-declarations`, it builds for me using the Accelerate framework.

[1]: https://github.com/jeromerobert/hmat-oss/blob/0b05cd2e15476944f73ca5cfe65a87157f323ce1/CMake/FindCBLAS.cmake#L64
[2]: https://github.com/NixOS/nixpkgs/blob/8b4f68352d07350d94533bf50c81c31862a20f59/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json#L368-L390
