From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galah: 0-unstable-2024-04-28 -> 1.1.1
Date: Sun, 15 Nov 2026 01:28:20 +0000
Message-ID: <588422.patch.5881ee71ebd1@nixpkgs.nixlore.dev>
In-Reply-To: <588422@nixpkgs.nixlore.dev>
References: <588422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588422/commits/5881ee71ebd199d0df6a750213bc80a31ddd781e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/0x4D31/galah/compare/v0-unstable-2024-04-28...v1.1.1

Changelog: https://github.com/0x4D31/galah/releases/tag/1.1.1
---
 pkgs/by-name/ga/galah/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ga/galah/package.nix b/pkgs/by-name/ga/galah/package.nix
index edcb18ba1e4d..ce75ed56be0f 100644
--- a/pkgs/by-name/ga/galah/package.nix
+++ b/pkgs/by-name/ga/galah/package.nix
@@ -4,29 +4,27 @@
   fetchFromGitHub,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "galah";
-  version = "0-unstable-2024-04-28";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "0x4D31";
     repo = "galah";
-    rev = "69346522df6e5849ca808546d40f1ee0a70f56d8";
-    hash = "sha256-9Muo08AYtpMmLvpWl2W/WbvyFl8h364BzDbmcJteIAg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dGUsZs7rZsCwtwP4WI5JWWC/DyXb+5hQSMAXLRM+PZg=";
   };
 
-  vendorHash = "sha256-+I4K5T6fQcS7KJexFGxpjq5QUX9VnopK8i81veeP6Cw=";
+  vendorHash = "sha256-ZyO2PJgc4KYltiiYMOwxVwTuB+yjtxC7BP1QMrVwEQ4=";
 
-  ldflags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   meta = {
     description = "LLM-powered web honeypot using the OpenAI API";
     homepage = "https://github.com/0x4D31/galah";
+    changelog = "https://github.com/0x4D31/galah/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "galah";
   };
-}
+})
