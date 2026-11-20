From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.macaulay2: fix homepage
Date: Fri, 20 Nov 2026 19:14:52 +0000
Message-ID: <590966.patch.4612428b8f6f@nixpkgs.nixlore.dev>
In-Reply-To: <590966@nixpkgs.nixlore.dev>
References: <590966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590966/commits/4612428b8f6ff1ba049b2db6e1082541819e030f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/macaulay2/default.nix    | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
index 7ee4b5ff9646..f4efd27905f4 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
@@ -7,10 +7,6 @@
 }:
 let
   version = "1.26.06";
-in
-vimUtils.buildVimPlugin {
-  pname = "macaulay2";
-  inherit version;
 
   # we don't need the whole (rather large) repo
   src = fetchFromGitHub {
@@ -19,6 +15,10 @@ vimUtils.buildVimPlugin {
     rootDir = "M2/Macaulay2/editors/vim";
     hash = "sha256-F/Vo8tOA/ZRczZJiUHY0Sr3ibRXHBLtqqSYIamqjk18=";
   };
+in
+vimUtils.buildVimPlugin {
+  pname = "macaulay2";
+  inherit version src;
 
   postPatch = ''
     substituteInPlace "ftplugin/m2.vim" \
@@ -40,7 +40,7 @@ vimUtils.buildVimPlugin {
   meta = {
     inherit (macaulay2.meta) maintainers platforms;
     description = "Syntax highlighting and key mappings to send code to a running Macaulay2 session.";
-    homepage = "https://github.com/Macaulay2/M2/tree/stable/M2/Macaulay2/editors/vim";
+    homepage = "https://github.com/Macaulay2/M2/tree/${src.rev}/M2/Macaulay2/editors/vim";
     license =
       with lib.licenses;
       OR [
