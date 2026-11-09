From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flare-signal: fix build
Date: Mon, 09 Nov 2026 19:33:53 +0000
Message-ID: <585659.patch.13c99028dfbe@nixpkgs.nixlore.dev>
In-Reply-To: <585659@nixpkgs.nixlore.dev>
References: <585659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585659/commits/13c99028dfbe068e0de27d88b4ef261bfa249e1a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flare-signal/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 2dfa9ffa355b..1ccccf22f653 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -20,6 +20,9 @@
   blueprint-compiler,
   desktop-file-utils,
   wrapGAppsHook4,
+  aws-lc,
+  sqlcipher,
+  sqlite,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,12 +56,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     gtksourceview5
     libadwaita
     libsecret
     libspelling
     openssl
     protobuf
+    sqlcipher
+    sqlite
 
     # To reproduce audio messages
     gst_all_1.gstreamer
