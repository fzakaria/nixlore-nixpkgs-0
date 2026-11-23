From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quake-shareware: use `mkLicense` instead of handwritten license
Date: Mon, 23 Nov 2026 10:11:03 +0000
Message-ID: <592054.patch.4174988e6149@nixpkgs.nixlore.dev>
In-Reply-To: <592054@nixpkgs.nixlore.dev>
References: <592054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592054/commits/4174988e61498d6e76f4395240ed818aecb2c334
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quake-shareware/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quake-shareware/package.nix b/pkgs/by-name/qu/quake-shareware/package.nix
index 737a75a168cb..1bf628a2b4ba 100644
--- a/pkgs/by-name/qu/quake-shareware/package.nix
+++ b/pkgs/by-name/qu/quake-shareware/package.nix
@@ -13,7 +13,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchurl {
     url = "https://github.com/Jason2Brownlee/QuakeOfficialArchive/raw/main/bin/quake106.zip";
     hash = "sha256-7GydNLGuAlKsAGYEW2YRp5GcKg14o6Ztk4eo9ZdVMjk=";
-    meta.license = {
+    meta.license = lib.licenses.mkLicense {
+      shortName = "IDSLicense";
+      fullName = "ID SOFTWARE LICENSE";
       url = "https://github.com/id-Software/Quake/raw/master/WinQuake/data/SLICNSE.TXT";
       free = false;
       redistributable = true;
