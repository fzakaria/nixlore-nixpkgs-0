From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfyaml: Fix C11 atomics detection and buggy macros for C++ compatibility
Date: Wed, 06 May 2026 11:08:26 +0000
Message-ID: <517273.patch.081c71f3465c@nixpkgs.nixlore.dev>
In-Reply-To: <517273@nixpkgs.nixlore.dev>
References: <517273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517273/commits/081c71f3465cd8be9aa3f4ef39812916b8e9764f
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following build failure that I experience in nix-ros-overlay:

    In file included from /nix/store/siismk0v9aifm29q8qy5v02zy9s2006a-libfyaml-0.9.6-dev/include/libfyaml.h:83,
                     from /build/mrpt_ros-release-release-lyrical-mrpt_libbase-2.15.14-3/build/mrpt-build/src/mrpt/libs/containers/src/yaml.cpp:24:
    /nix/store/siismk0v9aifm29q8qy5v02zy9s2006a-libfyaml-0.9.6-dev/include/libfyaml/libfyaml-atomics.h:431:33: error: expected primary-expression before ')' token
      431 | fy_atomic_get_and_clear_counter(FY_ATOMIC(uint64_t) *ptr)
          |                                 ^~~~~~~~~

See https://github.com/pantoniou/libfyaml/pull/267.
---
 pkgs/by-name/li/libfyaml/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libfyaml/package.nix b/pkgs/by-name/li/libfyaml/package.nix
index ebbaae3748d8..ce5d57c17d82 100644
--- a/pkgs/by-name/li/libfyaml/package.nix
+++ b/pkgs/by-name/li/libfyaml/package.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/pantoniou/libfyaml/commit/9192deaac095f9881cc1e5756dede683f36b09d6.diff";
       hash = "sha256-cNL9wQtxIRg/ShZLJP4qHYNFRrYo9kRG+/U+3FiUeaI=";
     })
+    # backport "Fix C11 atomics detection and buggy macros for C++ compatibility"
+    (fetchpatch {
+      url = "https://github.com/pantoniou/libfyaml/commit/1026d76850909dc9b1c5f95b8cd94e865a313fd5.diff";
+      hash = "sha256-0YfOqdqHdELFMqr52TDAC3BNFLkcuxvuJY5b9yZ7NFk=";
+    })
   ];
 
   nativeBuildInputs = [
