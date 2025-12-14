From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.fio: fixup build
Date: Sun, 14 Dec 2025 04:42:15 +0000
Message-ID: <470616.patch.6fc1c8a54ecd@nixpkgs.nixlore.dev>
In-Reply-To: <470616@nixpkgs.nixlore.dev>
References: <470616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470616/commits/6fc1c8a54ecd844920d9cb0a1e26560e8111148a
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fio/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
index 02ac086b8c21..a5fd7b26072c 100644
--- a/pkgs/by-name/fi/fio/package.nix
+++ b/pkgs/by-name/fi/fio/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   makeWrapper,
   libaio,
   pkg-config,
@@ -24,6 +25,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-m4JskjSc/KHjID+6j/hbhnGzehPxMxA3m2Iyn49bJDU=";
   };
 
+  patches = [
+    # https://github.com/axboe/fio/pull/2029
+    (fetchpatch {
+      url = "https://github.com/axboe/fio/commit/ccce76d2850d6e52da3d7986c950af068fbfe0fd.patch";
+      hash = "sha256-0jN3q1vTiU6YkdXrcTAOzqRqgu8sW8AWO4KkANi0XKo=";
+    })
+  ];
+
   buildInputs = [
     python3
     zlib
