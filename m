From: "netcrns" <crns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infra-arcana: cmake 4 patches
Date: Mon, 13 Oct 2025 21:43:07 +0000
Message-ID: <451803.patch.3cfaca272d65@nixpkgs.nixlore.dev>
In-Reply-To: <451803@nixpkgs.nixlore.dev>
References: <451803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451803/commits/3cfaca272d65982e8d94d3ecabe1d36b35e13e0e
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infra-arcana/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/in/infra-arcana/package.nix b/pkgs/by-name/in/infra-arcana/package.nix
index d9acf1781162..dddb888932d3 100644
--- a/pkgs/by-name/in/infra-arcana/package.nix
+++ b/pkgs/by-name/in/infra-arcana/package.nix
@@ -7,6 +7,7 @@
   SDL2,
   SDL2_image,
   SDL2_mixer,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,22 @@ stdenv.mkDerivation rec {
     hash = "sha256-b7YRhoQa298fcP4cXlWhLXajjL0M3Mk4Kbb81iH6s5w=";
   };
 
+  # NOTE(netcrns):
+  # both needed for cmake 4 update,
+  # can be removed after next stable infra-arcana release.
+  patches = [
+    # Remove CMake minimum version requirement
+    (fetchpatch {
+      url = "https://gitlab.com/martin-tornqvist/ia/-/commit/6d82fe8ac58cfb33b65eb1c345d6a73d7c0a300b.patch";
+      sha256 = "sha256-WaJKcjKQ9Ip46MM4W2lTFu1ev1lutbgXpceWX2KnffI=";
+    })
+    # Re-add required CMake version, raise to higher version
+    (fetchpatch {
+      url = "https://gitlab.com/martin-tornqvist/ia/-/commit/51ca3d3cf577a159d65799124c3d19b7c6d49057.patch";
+      sha256 = "sha256-+GklNdHsywxN8tCciPjRK9/H75hoSp3oh7rIj6J0gMM=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     makeWrapper
