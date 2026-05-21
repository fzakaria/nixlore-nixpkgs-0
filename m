From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] OVMF-cloud-hypervisor: add structuredAttrs, remove dead code
Date: Thu, 21 May 2026 15:15:07 +0000
Message-ID: <522690.patch.4d3b5adb1f69@nixpkgs.nixlore.dev>
In-Reply-To: <522690@nixpkgs.nixlore.dev>
References: <522690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522690/commits/4d3b5adb1f692d297c8e8425a8509c09af233bdc
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
index 035fa814b072..58d1ab239a78 100644
--- a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
+++ b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
@@ -36,12 +36,8 @@
 }:
 
 let
-  cpuName = stdenv.hostPlatform.parsed.cpu.name;
-
   version = lib.getVersion edk2;
 
-  OvmfPkKek1AppPrefix = "4e32566d-8e9e-4f52-81d3-5bb9715f9727";
-
   debian-edk-src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "qemu-team";
@@ -56,9 +52,6 @@ let
     rev = "refs/tags/debian/2025.02-8";
     hash = "sha256-n/6T5UBwW8U49mYhITRZRgy2tNdipeU4ZgGGDu9OTkg=";
   };
-
-  buildPrefix = "Build/*/*";
-
 in
 
 edk2.mkDerivation projectDscPath (finalAttrs: {
@@ -81,6 +74,7 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   hardeningDisable = [
     "format"
