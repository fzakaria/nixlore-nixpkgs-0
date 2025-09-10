From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: update to qt6, make qt optional
Date: Wed, 10 Sep 2025 14:00:25 +0000
Message-ID: <432411.c3275112905@nixpkgs.nixlore.dev>
In-Reply-To: <432411@nixpkgs.nixlore.dev>
References: <432411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432411#issuecomment-3275112905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `fex.override { withQt = false; }` is broken:
> 
> ```
> Running phase: fixupPhase
> @nix {"action":"setPhase","phase":"fixupPhase"}
> /nix/store/mwwx1jklblgc6rs6z0nyczwfgmfk1h0m-stdenv-linux/setup: line 269: wrapQtApp: command not found
> ```

Found another issue. I would recommend to add an alias to catch this on updates.

```
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL)
-- Found ZLIB: /nix/store/7432dh2mawhlg0wxx59jihwcjhydl7ha-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR)
CMake Error at /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
  Could NOT find OpenSSL, try to set the path to OpenSSL root folder in the
  system variable OPENSSL_ROOT_DIR (missing: OPENSSL_CRYPTO_LIBRARY
  OPENSSL_INCLUDE_DIR Crypto)
Call Stack (most recent call first):
  /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/share/cmake-3.31/Modules/FindOpenSSL.cmake:691 (find_package_handle_standard_args)
  ThunkLibs/Generator/CMakeLists.txt:2 (find_package)


-- Configuring incomplete, errors occurred!
```
