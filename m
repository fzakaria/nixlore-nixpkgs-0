From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_11/14]_hareThirdParty.hare-json:_0-unstable-2024-04-19_?= =?utf-8?q?=E2=86=92_0.26.0.0?=
Date: Sun, 01 Mar 2026 10:08:34 +0000
Message-ID: <495479.patch.acde0c2cff99@nixpkgs.nixlore.dev>
In-Reply-To: <495479@nixpkgs.nixlore.dev>
References: <495479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495479/commits/acde0c2cff99f11befe2c7640e60bcf9ca8a4540
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-json/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-json/default.nix b/pkgs/development/hare-third-party/hare-json/default.nix
index 09608c170de7..397e826a6a29 100644
--- a/pkgs/development/hare-third-party/hare-json/default.nix
+++ b/pkgs/development/hare-third-party/hare-json/default.nix
@@ -1,20 +1,19 @@
 {
   fetchFromSourcehut,
   hareHook,
-  harec,
   lib,
   stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-json";
-  version = "0-unstable-2024-04-19";
+  version = "0.26.0.0";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-json";
-    rev = "b6aeae96199607a1f3b4d437d5c99f821bd6a6b6";
-    hash = "sha256-mgUzHGXbaJdWm7qUn7mWdDUQBgbEjh42O+Lo0ok80Wo=";
+    tag = finalAttrs.version;
+    hash = "sha256-vAT10QGFwazM5PYLQpW0ebFGa2sScXWM87jzI+m4/eM=";
   };
 
   nativeBuildInputs = [ hareHook ];
@@ -28,6 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "This package provides JSON support for Hare";
     license = with lib.licenses; [ mpl20 ];
     maintainers = with lib.maintainers; [ starzation ];
-    inherit (harec.meta) platforms badPlatforms;
+    inherit (hareHook.meta) platforms badPlatforms;
   };
 })
