From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kustomize: modernize
Date: Sat, 30 Aug 2025 00:40:35 +0000
Message-ID: <438451.patch.da4b0677231e@nixpkgs.nixlore.dev>
In-Reply-To: <438451@nixpkgs.nixlore.dev>
References: <438451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438451/commits/da4b0677231eefb7d02cdb82263dbbed64bf10a9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kustomize/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 1580712f559d..8f4e4656bde7 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -5,7 +5,7 @@
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "kustomize";
   version = "5.7.1";
 
@@ -15,14 +15,14 @@ buildGoModule rec {
     in
     [
       "-s"
-      "-X ${t}.version=v${version}" # add 'v' prefix to match official releases
-      "-X ${t}.gitCommit=${src.rev}"
+      "-X ${t}.version=v${finalAttrs.version}" # add 'v' prefix to match official releases
+      "-X ${t}.gitCommit=${finalAttrs.src.rev}"
     ];
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
-    repo = pname;
-    rev = "kustomize/v${version}";
+    repo = "kustomize";
+    rev = "kustomize/v${finalAttrs.version}";
     hash = "sha256-eLj9OQlHZph/rI3om6S5/0sYxjgYloUWag2mS0hEpCE=";
   };
 
@@ -40,7 +40,7 @@ buildGoModule rec {
       --zsh <($out/bin/kustomize completion zsh)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Customization of kubernetes YAML configurations";
     mainProgram = "kustomize";
     longDescription = ''
@@ -49,8 +49,8 @@ buildGoModule rec {
       as is.
     '';
     homepage = "https://github.com/kubernetes-sigs/kustomize";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       carlosdagos
       vdemeester
       periklis
@@ -59,4 +59,4 @@ buildGoModule rec {
       saschagrunert
     ];
   };
-}
+})
