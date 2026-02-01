From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cyclonedx-gomod: migrate to finalAttrs
Date: Sun, 01 Feb 2026 00:37:08 +0000
Message-ID: <485775.patch.3f35dc717aba@nixpkgs.nixlore.dev>
In-Reply-To: <485775@nixpkgs.nixlore.dev>
References: <485775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485775/commits/3f35dc717abaff81b2d5cdb04aee3806fde3f8ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedx-gomod/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedx-gomod/package.nix b/pkgs/by-name/cy/cyclonedx-gomod/package.nix
index c0f82f762b70..519092e9e148 100644
--- a/pkgs/by-name/cy/cyclonedx-gomod/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-gomod/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "cyclonedx-gomod";
   version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cyclonedx-gomod";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-x0/Sei1uY8dDTYCFOgI2e6pe/5BjXLgt8YKKvSMBG4I=";
   };
 
@@ -28,9 +28,9 @@ buildGoModule rec {
   meta = {
     description = "Tool to create CycloneDX Software Bill of Materials (SBOM) from Go modules";
     homepage = "https://github.com/CycloneDX/cyclonedx-gomod";
-    changelog = "https://github.com/CycloneDX/cyclonedx-gomod/releases/tag/v${version}";
+    changelog = "https://github.com/CycloneDX/cyclonedx-gomod/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "cyclonedx-gomod";
   };
-}
+})
