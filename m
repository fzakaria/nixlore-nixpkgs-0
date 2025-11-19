From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rt5677-firmware: 995de6c -> 4.16-10, modernize, set sourceProvenance
Date: Wed, 19 Nov 2025 13:15:03 +0000
Message-ID: <463182.patch.d228f25ee7f3@nixpkgs.nixlore.dev>
In-Reply-To: <463182@nixpkgs.nixlore.dev>
References: <463182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463182/commits/d228f25ee7f342fb00436e91386982f48ff115f2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rt5677-firmware/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/rt/rt5677-firmware/package.nix b/pkgs/by-name/rt/rt5677-firmware/package.nix
index 675e42660ada..7ec294d8780b 100644
--- a/pkgs/by-name/rt/rt5677-firmware/package.nix
+++ b/pkgs/by-name/rt/rt5677-firmware/package.nix
@@ -4,14 +4,15 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation {
-  name = "rt5677-firmware";
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rt5677-firmware";
+  version = "4.16-10";
 
   src = fetchFromGitHub {
     owner = "raphael";
     repo = "linux-samus";
-    rev = "995de6c2093797905fbcd79f1a3625dd3f50be37";
-    sha256 = "sha256-PjPFpz4qJLC+vTomV31dA3AKGjfYjKB2ZYfUpnj61Cg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fghU20fqKDhmisXI42t23omWYCRs0HAyzCp4c2GMZc0";
   };
 
   installPhase = ''
@@ -19,10 +20,11 @@ stdenvNoCC.mkDerivation {
     cp ./firmware/rt5677_elf_vad $out/lib/firmware
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Firmware for Realtek rt5677 device";
-    license = licenses.unfreeRedistributableFirmware;
-    maintainers = [ maintainers.zohl ];
-    platforms = platforms.linux;
+    license = lib.licenses.unfreeRedistributableFirmware;
+    maintainers = with lib.maintainers; [ zohl ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
-}
+})
