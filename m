From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonnet: fix for CMake v4
Date: Wed, 08 Oct 2025 12:37:24 +0000
Message-ID: <449905.patch.eb91633dbaf2@nixpkgs.nixlore.dev>
In-Reply-To: <449905@nixpkgs.nixlore.dev>
References: <449905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449905/commits/eb91633dbaf26ceab3d5bacfdf778588eb5253c8
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonnet/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/js/jsonnet/package.nix b/pkgs/by-name/js/jsonnet/package.nix
index b1f40c5252a0..c86463605ea4 100644
--- a/pkgs/by-name/js/jsonnet/package.nix
+++ b/pkgs/by-name/js/jsonnet/package.nix
@@ -4,6 +4,7 @@
   jekyll,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   gtest,
 }:
 
@@ -22,6 +23,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-QHp0DOu/pqcgN7di219cHzfFb7fWtdGGE6J1ZXgbOGQ=";
   };
 
+  patches = [
+    # ref. https://github.com/google/jsonnet/pull/1249 merged upstream
+    (fetchpatch {
+      url = "https://github.com/google/jsonnet/commit/6c87c1b0e1e18d25898be071c1b231e264f05a8c.patch";
+      hash = "sha256-KprhMKwUCpvLiMT/grfqZ8Vt9rbosIizQgNMStuV8/U=";
+    })
+  ];
+
   nativeBuildInputs = [
     jekyll
     cmake
