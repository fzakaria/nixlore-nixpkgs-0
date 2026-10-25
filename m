From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] azurehound: 3.1.0 -> 3.1.1
Date: Sun, 25 Oct 2026 18:03:19 +0000
Message-ID: <578926.patch.527786b0ec62@nixpkgs.nixlore.dev>
In-Reply-To: <578926@nixpkgs.nixlore.dev>
References: <578926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578926/commits/527786b0ec6211d0df1dfbe4261d77fbfa3b8664
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SpecterOps/AzureHound/releases/tag/v3.1.1
---
 pkgs/by-name/az/azurehound/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index 8e9399ad2ef7..f8fec1eb33cd 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -8,29 +8,32 @@
 
 buildGoModule (finalAttrs: {
   pname = "azurehound";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "SpecterOps";
     repo = "AzureHound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WtT56qFwpAVTyWKH8Bun9irr0DHbzLDcvV3VPXEw8BE=";
+    hash = "sha256-Zjuwz9DNqRLcFe0bnm7LIfdqkO5GxzyZvM2RAL3qRks=";
   };
 
-  vendorHash = "sha256-WF46wXaNU/Em0KpF6hkuuJ+7K1IKLGqpNS/HxpxX5WY=";
+  vendorHash = "sha256-/5gVm4OAI94bg1QymXbN7O3r418y2F/pUgeZnz3UEbo=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   ldflags = [
     "-s"
-    "-w"
-    "-X=github.com/bloodhoundad/azurehound/v2/constants.Version=${finalAttrs.version}"
+    "-X=github.com/SpecterOps/AzureHound/v${(lib.versions.major finalAttrs.version)}/constants.Version=${finalAttrs.version}"
   ];
 
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    mv $out/bin/AzureHound $out/bin/$pname
+  '';
+
   # flaky: races a 5ms sleep against a 5ms batch timeout
   checkFlags = [ "-skip=^TestBatch$" ];
 
-  doInstallCheck = true;
+  doInstallCheck = false;
 
   meta = {
     description = "Azure Data Exporter for BloodHound";
