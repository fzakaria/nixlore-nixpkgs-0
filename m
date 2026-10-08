From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/48] headlamp-server: remove redundant strictDeps, use finalAttrs
Date: Thu, 08 Oct 2026 18:33:23 +0000
Message-ID: <571819.patch.264dd59278cb@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/264dd59278cb4ca8f1b74b3734206694cd565675
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headlamp-server/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/headlamp-server/package.nix b/pkgs/by-name/he/headlamp-server/package.nix
index 5abca97e1995..8db3763c03fe 100644
--- a/pkgs/by-name/he/headlamp-server/package.nix
+++ b/pkgs/by-name/he/headlamp-server/package.nix
@@ -6,17 +6,16 @@
   writeShellScript,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "headlamp-server";
   version = "0.43.0";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "headlamp";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6TGKBKR0WR4Xv7lGCgMFVG/nc19oMOP5cJcgT0bw6Ag=";
   };
 
@@ -30,7 +29,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/kubernetes-sigs/headlamp/backend/pkg/kubeconfig.Version=${version}"
+    "-X github.com/kubernetes-sigs/headlamp/backend/pkg/kubeconfig.Version=${finalAttrs.version}"
     "-X github.com/kubernetes-sigs/headlamp/backend/pkg/kubeconfig.AppName=Headlamp"
   ];
 
@@ -51,9 +50,9 @@ buildGoModule rec {
   meta = {
     description = "An easy-to-use and extensible Kubernetes web UI";
     homepage = "https://headlamp.dev";
-    changelog = "https://github.com/kubernetes-sigs/headlamp/releases/tag/v${version}";
+    changelog = "https://github.com/kubernetes-sigs/headlamp/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dylanmtaylor ];
     mainProgram = "headlamp-server";
   };
-}
+})
