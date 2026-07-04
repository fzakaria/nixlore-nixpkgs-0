From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] minikube: Add pre and post runHook to build- and installPhase
Date: Sat, 04 Jul 2026 06:28:30 +0000
Message-ID: <538313.patch.4731868dabbc@nixpkgs.nixlore.dev>
In-Reply-To: <538313@nixpkgs.nixlore.dev>
References: <538313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538313/commits/4731868dabbc8e216da7eca4ff82b73bfba8ff79
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 47da639e34af..462e61a6ac33 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -56,10 +56,16 @@ buildGoModule (finalAttrs: {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libvirt ];
 
   buildPhase = ''
+    runHook preBuild
+
     make COMMIT=${finalAttrs.src.rev}
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install out/minikube -Dt $out/bin
 
     wrapProgram $out/bin/minikube --set MINIKUBE_WANTUPDATENOTIFICATION false
@@ -68,6 +74,8 @@ buildGoModule (finalAttrs: {
       $out/bin/minikube completion $shell > minikube.$shell
       installShellCompletion minikube.$shell
     done
+
+    runHook postInstall
   '';
 
   meta = {
