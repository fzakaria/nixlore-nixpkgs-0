From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tempo: 2.8.1 -> 2.8.2
Date: Fri, 08 Aug 2025 14:29:37 +0000
Message-ID: <432025.patch.f08ea14467a1@nixpkgs.nixlore.dev>
In-Reply-To: <432025@nixpkgs.nixlore.dev>
References: <432025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432025/commits/f08ea14467a1029400a4a5663b73a56f1701bea8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/tempo/releases/tag/v2.8.2
---
 pkgs/by-name/te/tempo/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/te/tempo/package.nix b/pkgs/by-name/te/tempo/package.nix
index a3acabedac1b..2f52cb8cbe7e 100644
--- a/pkgs/by-name/te/tempo/package.nix
+++ b/pkgs/by-name/te/tempo/package.nix
@@ -5,16 +5,16 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "tempo";
-  version = "2.8.1";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "tempo";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-RzDOx2ZyA0ZntFD1ryfipsgPsxVmsdOusZ37RCnQQnM=";
+    hash = "sha256-mROhsqbCwPulxtg3pHVZi8FmW9PrYzGPdE0ajVvzRBY=";
   };
 
   vendorHash = null;
@@ -29,9 +29,9 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=main.Version=${version}"
+    "-X=main.Version=${finalAttrs.version}"
     "-X=main.Branch=<release>"
-    "-X=main.Revision=${version}"
+    "-X=main.Revision=${finalAttrs.version}"
   ];
 
   # tests use docker
@@ -41,8 +41,9 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "High volume, minimal dependency trace storage";
+    changelog = "https://github.com/grafana/tempo/releases/tag/v${finalAttrs.version}";
     license = licenses.asl20;
     homepage = "https://grafana.com/oss/tempo/";
     maintainers = [ ];
   };
-}
+})
