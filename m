From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minikube: Install kubectl symlink
Date: Mon, 29 Jun 2026 07:46:53 +0000
Message-ID: <536566.patch.7885989077ca@nixpkgs.nixlore.dev>
In-Reply-To: <536566@nixpkgs.nixlore.dev>
References: <536566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536566/commits/7885989077cab5900acbe114fc5722da845e2da2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Official docs: https://minikube.sigs.k8s.io/docs/handbook/kubectl/

Thanks to @afh from https://github.com/NixOS/nixpkgs/pull/538313

(cherry picked from commit 671292de263930c1e076640d25b2f3a586fee9d4)
---
 pkgs/by-name/mi/minikube/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 9a012e7aa5a8..9fc1a2e0a432 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -72,6 +72,7 @@ buildGoModule (finalAttrs: {
     installBin out/minikube
 
     wrapProgram $out/bin/minikube --set MINIKUBE_WANTUPDATENOTIFICATION false
+    ln -sv $out/bin/minikube $out/bin/kubectl
 
     for shell in bash zsh fish; do
       $out/bin/minikube completion $shell > minikube.$shell
