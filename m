From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zug: disable failing test with gcc 16
Date: Sun, 27 Sep 2026 20:13:14 +0000
Message-ID: <567620.patch.4aaac6299b26@nixpkgs.nixlore.dev>
In-Reply-To: <567620@nixpkgs.nixlore.dev>
References: <567620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567620/commits/4aaac6299b264ae1aa23e84bdc25fde1b688a1a3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc 16 changed the behavior of std::generate_anonical to match P0952R2,
which changes some of the properties of random function output. the
simple random_sample test relied on these properties, and now fails. an
issue has been open upstream since may 2026, with no response. to work
around this, we disable the offending test.

an alternative would be to build zug with
`-D_GLIBCXX_USE_OLD_GENERATE_CANONICAL` to opt-out of this behavior,
but given that this is somewhat fragile in general, it seems fine to
just disable this test. there is another test with a custom
deterministic engine to validate that the code isn't broken as well.
---
 pkgs/by-name/zu/zug/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
index 9c76aed52cb1..5c6a2bdcaeb1 100644
--- a/pkgs/by-name/zu/zug/package.nix
+++ b/pkgs/by-name/zu/zug/package.nix
@@ -18,6 +18,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-0HrvCpbVnxEvwvG4btXu0hRzdcHsGwM/HUWES/fmxrs=";
   };
 
+  # this test assumes properties of a random sampling function, which no longer
+  # holds after gcc 16's implementation of
+  # "P0952R2: A new specification for std::generate_canonical"
+  # https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2023/p0952r2.html
+  # https://github.com/arximboldi/zug/issues/54
+  #
+  # zug plumbs in its test suite in very non-standard ways, making it annoying
+  # to disable tests through standard ctest machinery. this appears to be the
+  # easiest way.
+  postPatch = ''
+    substituteInPlace test/transducer/random_sample.cpp --replace-fail \
+      'TEST_CASE("random_sample, simple")' \
+      'TEST_CASE("random_sample, simple", "[.]")'
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
