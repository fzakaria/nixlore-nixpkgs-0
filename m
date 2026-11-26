From: "Maharshi Basu" <basumaharshi10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/43] libraw: patch CVE-2026-135177
Date: Thu, 26 Nov 2026 08:15:30 +0000
Message-ID: <593487.patch.cc7bb69a02c9@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/cc7bb69a02c97165e1ac1581596c0f492ffefe62
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream fix for out-of-bounds read vulnerability in LibRaw::pentax_4shot_load_raw()
Commit: https://github.com/LibRaw/LibRaw/commit/38181ab0bab4346583dbb4cf3d8c98ac
---
 pkgs/by-name/li/libraw/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index f9253189c323..68ba2e5a6dfb 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   testers,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   lcms2,
   pkg-config,
@@ -24,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7ETGLRYVvOAChiE4Fr3wKbfFuysg5QtgL/swf1xQbzc=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-135177.patch";
+      url = "https://github.com/LibRaw/LibRaw/commit/38181ab0bab4346583dbb4cf3d8c98ace8470893.patch";
+      hash = "sha256-mAXNwe56BPc/ahiv7boh0TMq2NshkGeUBBm/RKwTQ04=";
+    })
+  ];
+
   outputs = [
     "out"
     "lib"
