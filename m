From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] selfci: use fetchFromRadicle
Date: Sun, 01 Mar 2026 18:47:54 +0000
Message-ID: <495576.patch.6fef42acea26@nixpkgs.nixlore.dev>
In-Reply-To: <495576@nixpkgs.nixlore.dev>
References: <495576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495576/commits/6fef42acea267e2bb8cd24c03fc974c0239ab0ab
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selfci/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
index a5c4f3d33b83..5f0705a841f2 100644
--- a/pkgs/by-name/se/selfci/package.nix
+++ b/pkgs/by-name/se/selfci/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchgit,
+  fetchFromRadicle,
   nix-update-script,
   rustPlatform,
   git,
@@ -11,8 +11,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "selfci";
   version = "0-unstable-2026-01-17";
 
-  src = fetchgit {
-    url = "https://radicle.dpc.pw/z2tDzYbAXxTQEKTGFVwiJPajkbeDU.git";
+  src = fetchFromRadicle {
+    seed = "radicle.dpc.pw";
+    repo = "z2tDzYbAXxTQEKTGFVwiJPajkbeDU";
     rev = "83e693dada851ce0da32713869d3da02c52ed257";
     hash = "sha256-f0BfHvIQnhhiPie3a+9MeEGzZ+/KcgrbKBneu8Jo+xs=";
   };
@@ -38,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Minimalistic local-first Unix-philosophy-abiding CI";
-    homepage = "https://app.radicle.xyz/nodes/radicle.dpc.pw/rad%3Az2tDzYbAXxTQEKTGFVwiJPajkbeDU";
+    homepage = finalAttrs.src.homeUrl;
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       dvn0
