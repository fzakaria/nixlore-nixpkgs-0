From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swayfx-unwrapped: 0.5.3 -> 0.6
Date: Wed, 05 Aug 2026 21:57:59 +0000
Message-ID: <549685.patch.e062076ec76b@nixpkgs.nixlore.dev>
In-Reply-To: <549685@nixpkgs.nixlore.dev>
References: <549685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549685/commits/e062076ec76bd8d72f1bc622ce2b5bc761f08543
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wlrfx/swayfx/releases/tag/0.6

also the repo was moved to an org thus the change to wlrfx
---
 pkgs/by-name/sw/swayfx-unwrapped/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index 5d460d379065..e3e46455a024 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -22,10 +22,10 @@
   json_c,
   libevdev,
   scdoc,
-  scenefx_0_4,
+  scenefx_0_5,
   wayland-scanner,
   libxcb-wm,
-  wlroots_0_19,
+  wlroots_0_20,
   testers,
   nixosTests,
   # Used by the NixOS module:
@@ -44,13 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
     ;
 
   pname = "swayfx-unwrapped";
-  version = "0.5.3";
+  version = "0.6";
 
   src = fetchFromGitHub {
-    owner = "WillPower3309";
+    owner = "wlrfx";
     repo = "swayfx";
     tag = finalAttrs.version;
-    hash = "sha256-TZNN5pQhH/10DfntCfGHL1kuAceLMYbxwa4RFq7OmrQ=";
+    hash = "sha256-yvVqwgKEZt/JbT4cxyRA95oK1t/KcZ2AvI5/o7gYa0M=";
   };
 
   separateDebugInfo = true;
@@ -96,10 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     pango
     pcre2
-    scenefx_0_4
+    scenefx_0_5
     wayland
     wayland-protocols
-    (wlroots_0_19.override { inherit (finalAttrs) enableXWayland; })
+    (wlroots_0_20.override { inherit (finalAttrs) enableXWayland; })
   ]
   ++ lib.optionals finalAttrs.enableXWayland [ libxcb-wm ];
 
@@ -133,8 +133,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Sway, but with eye candy";
-    homepage = "https://github.com/WillPower3309/swayfx";
-    changelog = "https://github.com/WillPower3309/swayfx/releases/tag/${finalAttrs.version}";
+    homepage = finalAttrs.src.meta.homepage;
+    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       ricarch97
