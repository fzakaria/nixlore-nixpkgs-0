From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatcc: fix build with cmake4
Date: Tue, 14 Oct 2025 12:28:18 +0000
Message-ID: <451936.patch.c2bffe30d62f@nixpkgs.nixlore.dev>
In-Reply-To: <451936@nixpkgs.nixlore.dev>
References: <451936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451936/commits/c2bffe30d62f637f3b3f2a118180ba41b98eb003
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatcc/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/fl/flatcc/package.nix b/pkgs/by-name/fl/flatcc/package.nix
index 7c13f453f423..b0878e74b08a 100644
--- a/pkgs/by-name/fl/flatcc/package.nix
+++ b/pkgs/by-name/fl/flatcc/package.nix
@@ -24,6 +24,24 @@ stdenv.mkDerivation rec {
       url = "https://github.com/dvidelabs/flatcc/commit/5885e50f88248bc7ed398880c887ab23db89f05a.patch";
       hash = "sha256-z2HSxNXerDFKtMGu6/vnzGRlqfz476bFMjg4DVfbObQ";
     })
+    # Bump cmake to 2.8.12, required fox 3.16 patch
+    (fetchpatch {
+      name = "bump-cmake-version.patch";
+      url = "https://github.com/dvidelabs/flatcc/commit/5f07eda43caabd81a2bfa2857af0e3f26dc6d4ee.patch?full_index=1";
+      hash = "sha256-eRlkQw+YGRgCUjrlYB3I8w+/cPuJhgEfNUW/+TZhHlI=";
+    })
+    # Bump min. CMake to 3.16 and fix custom build rules
+    (fetchpatch {
+      name = "fix-cmake-version.patch";
+      url = "https://github.com/dvidelabs/flatcc/commit/385c27b23236dff7ad4fa35c59fd4f9143dcaae6.patch?full_index=1";
+      hash = "sha256-ORDby2LRRQdFrNc1owHKxo0TfMIxISj5SuD5oqvDFFo=";
+      excludes = [
+        "README.md"
+        "CHANGELOG.md"
+        "test/doublevec_test/CMakeLists.txt"
+        "test/monster_test_cpp/CMakeLists.txt"
+      ];
+    })
   ];
 
   nativeBuildInputs = [ cmake ];
