From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/14]_hareThirdParty.hare-ev:_0-unstable-2024-12-29_?= =?utf-8?q?=E2=86=92_0.26.0.0?=
Date: Sun, 01 Mar 2026 10:08:30 +0000
Message-ID: <495479.patch.97b85961ce23@nixpkgs.nixlore.dev>
In-Reply-To: <495479@nixpkgs.nixlore.dev>
References: <495479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495479/commits/97b85961ce238577688581c95f5c20c5c0cf92b5
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare-third-party/hare-ev/default.nix           | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-ev/default.nix b/pkgs/development/hare-third-party/hare-ev/default.nix
index 0e27a65b8634..64c149826efd 100644
--- a/pkgs/development/hare-third-party/hare-ev/default.nix
+++ b/pkgs/development/hare-third-party/hare-ev/default.nix
@@ -3,18 +3,18 @@
   hareHook,
   lib,
   stdenv,
-  unstableGitUpdater,
+  gitUpdater,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hare-ev";
-  version = "0-unstable-2024-12-29";
+  version = "0.26.0.0";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-ev";
-    rev = "48bf3855a48467579321ba56c3406e574b046638";
-    hash = "sha256-fWdmZj8j3CSVsWX7Yxf42iGwSZc0ae5/hTNtdeo9dkw=";
+    tag = finalAttrs.version;
+    hash = "sha256-Chetww+F46ZJ+cgVuoFXRVYOT9g13iBK5EembWXQhuc=";
   };
 
   nativeCheckInputs = [ hareHook ];
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
 
   doCheck = true;
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     description = "Event loop for Hare programs";
@@ -32,4 +32,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ colinsane ];
     inherit (hareHook.meta) platforms badPlatforms;
   };
-}
+})
