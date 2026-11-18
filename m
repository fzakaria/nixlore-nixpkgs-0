From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-backend: 0.2.4 -> 0.3.0
Date: Wed, 18 Nov 2026 10:23:31 +0000
Message-ID: <589874.patch.a97eae204ac7@nixpkgs.nixlore.dev>
In-Reply-To: <589874@nixpkgs.nixlore.dev>
References: <589874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589874/commits/a97eae204ac77b3d33a62b2e93fa6552a4a90a97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-backend/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform-backend/package.nix b/pkgs/by-name/te/terraform-backend/package.nix
index 08117dabde61..c427b3331a57 100644
--- a/pkgs/by-name/te/terraform-backend/package.nix
+++ b/pkgs/by-name/te/terraform-backend/package.nix
@@ -6,22 +6,29 @@
 
 buildGoModule (finalAttrs: {
   pname = "terraform-backend";
-  version = "0.2.4";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "nimbolus";
     repo = "terraform-backend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3y3W293ffjPqfUEcAXB8wEYOHwXaGGjxm3eiCuNEodw=";
+    hash = "sha256-2dqUkrBRkOKuEfoj8nvZrTCguiC3Vqw5gamPjR3Ql3w=";
   };
 
-  vendorHash = "sha256-2krZ1JVioWiVuAGflMzw0W0wITpHTMu8j1Kio+uCkvM=";
+  vendorHash = "sha256-tA/Ohm44lBtS4CyW2+8qCgyea0eiIV3631wNucVigeA=";
 
   ldflags = [
     "-s"
     "-w"
+    "-X github.com/nimbolus/terraform-backend/pkg/version.Version=v${finalAttrs.version}"
   ];
 
+  # this test wants a version name without `ldflags`
+  postPatch = ''
+    substituteInPlace pkg/server/migration_test.go \
+      --replace-fail '"dev", s.Metadata.TerraformBackendVersion' '"v${finalAttrs.version}", s.Metadata.TerraformBackendVersion'
+  '';
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
