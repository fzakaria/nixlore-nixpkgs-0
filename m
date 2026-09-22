From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libaom: 3.12.1 -> 3.15.0
Date: Tue, 22 Sep 2026 14:22:37 +0000
Message-ID: <521697.c5778237821@nixpkgs.nixlore.dev>
In-Reply-To: <521697@nixpkgs.nixlore.dev>
References: <521697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521697#issuecomment-5778237821
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately libheif still breaks for me (this PR picked atop nixpkgs master):
```
Call Stack (most recent call first):
  cmake/modules/FindOpenH264.cmake:19 (libfind_process)
  CMakeLists.txt:213 (find_package)


-- Could NOT find OpenH264 (missing: OpenH264_INCLUDE_DIR OpenH264_LIBRARIES) 
CMake Error at /nix/store/9srk1dvhmcrlvp8hwxkcm69zbx8hd3gk-libaom-3.15.0-dev/lib/cmake/AOM/AOMTargets.cmake:9>
  The imported target "AOM::aom_static" references the file

     "/nix/store/i9iq10a056vxbipljs4phgdsx7g561d3-libaom-3.15.0/lib/libaom.a"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/9srk1dvhmcrlvp8hwxkcm69zbx8hd3gk-libaom-3.15.0-dev/lib/cmake/AOM/AOMTargets.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/9srk1dvhmcrlvp8hwxkcm69zbx8hd3gk-libaom-3.15.0-dev/lib/cmake/AOM/AOMConfig.cmake:33 (include)
  cmake/modules/FindAOM.cmake:1 (find_package)
  CMakeLists.txt:239 (find_package)


-- Configuring incomplete, errors occurred!
```
