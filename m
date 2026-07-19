From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libaom: 3.12.1 -> 3.15.0
Date: Sun, 19 Jul 2026 13:33:31 +0000
Message-ID: <521697.r4730832534@nixpkgs.nixlore.dev>
In-Reply-To: <521697@nixpkgs.nixlore.dev>
References: <521697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521697#pullrequestreview-4730832534
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelogs seem fine. build `libaom` and `libaom.passthru.tests` on x86_64-linux, and it's *mostly* fine. however, `libheif` fails with
```
CMake Error at /nix/store/b42ivagbqk8r3wqwkwz7pjhgkz1gdjl6-libaom-3.14.1-dev/lib/cmake/AOM/AOMTargets.cmake:92 (message):
  The imported target "AOM::aom_static" references the file

     "/nix/store/zwlv2k2k7fax234fdzawzcxxg5i2zvhi-libaom-3.14.1/lib/libaom.a"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/b42ivagbqk8r3wqwkwz7pjhgkz1gdjl6-libaom-3.14.1-dev/lib/cmake/AOM/AOMTargets.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/b42ivagbqk8r3wqwkwz7pjhgkz1gdjl6-libaom-3.14.1-dev/lib/cmake/AOM/AOMConfig.cmake:33 (include)
  cmake/modules/FindAOM.cmake:1 (find_package)
  CMakeLists.txt:229 (find_package)
```

the build is fixed if you replace `libaom` with `libaom.static` in the `buildInputs` of `libheif`, so maybe we should do that? or perhaps the cmake changes here are incorrect? i'm not knowledgeable enough about cmake to know the correct solution.
