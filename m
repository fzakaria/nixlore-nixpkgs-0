From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvrocks: 2.16.0 -> 2.17.0
Date: Sat, 19 Sep 2026 12:25:33 +0000
Message-ID: <564902.patch.a067635c18a8@nixpkgs.nixlore.dev>
In-Reply-To: <564902@nixpkgs.nixlore.dev>
References: <564902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564902/commits/a067635c18a8a793774c9c5ae998f9a7321f8c14
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvrocks/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/kv/kvrocks/package.nix b/pkgs/by-name/kv/kvrocks/package.nix
index 70740f1b2ec7..0ff130ae0eab 100644
--- a/pkgs/by-name/kv/kvrocks/package.nix
+++ b/pkgs/by-name/kv/kvrocks/package.nix
@@ -3,7 +3,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   nixosTests,
 
   # keep-sorted start
@@ -110,25 +109,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kvrocks";
-  version = "2.16.0";
+  version = "2.17.0";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "kvrocks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CAbhOX7dmyXgl0STNjzALseXUzrpTPNy9tjoPACe0Os=";
+    hash = "sha256-OEHiAa634ooNLlBrIwHpvEmzzkHHprNuRIvQGxMPwl8=";
   };
 
   __structuredAttrs = true;
 
-  patches = [
-    # Fix build with jsoncons 1.9.0
-    (fetchpatch {
-      url = "https://github.com/apache/kvrocks/commit/50cd1f0da4c3eb8f8c86bad080410e556f18fc98.patch";
-      hash = "sha256-uqaVvBP4XOUvRJZGeHKLKQj0TVoKvxN24KhnNj5ebaM=";
-    })
-  ];
-
   postPatch = ''
     # Replace FetchContent-based cmake files with system library finders
     ${mkCmakeFile "rocksdb" {
