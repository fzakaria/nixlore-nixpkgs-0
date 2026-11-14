From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freefall: migrate to by-name
Date: Sat, 14 Nov 2026 17:08:48 +0000
Message-ID: <588278.patch.bfff28d6af83@nixpkgs.nixlore.dev>
In-Reply-To: <588278@nixpkgs.nixlore.dev>
References: <588278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588278/commits/bfff28d6af83ed2460fb9860d634ae79dac87c08
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefall/package.nix        | 41 +++++++++++++++++++++
 pkgs/os-specific/linux/freefall/default.nix | 38 -------------------
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 41 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/fr/freefall/package.nix
 delete mode 100644 pkgs/os-specific/linux/freefall/default.nix

diff --git a/pkgs/by-name/fr/freefall/package.nix b/pkgs/by-name/fr/freefall/package.nix
new file mode 100644
index 000000000000..df5f3f884e53
--- /dev/null
+++ b/pkgs/by-name/fr/freefall/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  linuxPackages,
+}:
+
+let
+  inherit (linuxPackages) kernel;
+in
+stdenv.mkDerivation {
+  inherit (kernel) version src;
+
+  pname = "freefall";
+
+  postPatch = ''
+    cd tools/laptop/freefall
+
+    # Default time-out is a little low, probably because the AC/lid status
+    # functions were never implemented. Because no-one still uses HDDs, right?
+    substituteInPlace freefall.c --replace "alarm(2)" "alarm(5)"
+  '';
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    inherit (kernel.meta) homepage license;
+
+    description = "Free-fall protection for spinning HP/Dell laptop hard drives";
+    mainProgram = "freefall";
+    longDescription = ''
+      Provides a shock protection facility in modern laptops with spinning hard
+      drives, by stopping all input/output operations on the internal hard drive
+      and parking its heads on the ramp when critical situations are anticipated.
+      Requires support for the ATA/ATAPI-7 IDLE IMMEDIATE command with unload
+      feature, which should cause the drive to switch to idle mode and unload the
+      disk heads, and an accelerometer device. It has no effect on SSD devices!
+    '';
+
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/freefall/default.nix b/pkgs/os-specific/linux/freefall/default.nix
deleted file mode 100644
index e5e9d03c6ac2..000000000000
--- a/pkgs/os-specific/linux/freefall/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  kernel,
-}:
-
-stdenv.mkDerivation {
-  inherit (kernel) version src;
-
-  pname = "freefall";
-
-  postPatch = ''
-    cd tools/laptop/freefall
-
-    # Default time-out is a little low, probably because the AC/lid status
-    # functions were never implemented. Because no-one still uses HDDs, right?
-    substituteInPlace freefall.c --replace "alarm(2)" "alarm(5)"
-  '';
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    inherit (kernel.meta) homepage license;
-
-    description = "Free-fall protection for spinning HP/Dell laptop hard drives";
-    mainProgram = "freefall";
-    longDescription = ''
-      Provides a shock protection facility in modern laptops with spinning hard
-      drives, by stopping all input/output operations on the internal hard drive
-      and parking its heads on the ramp when critical situations are anticipated.
-      Requires support for the ATA/ATAPI-7 IDLE IMMEDIATE command with unload
-      feature, which should cause the drive to switch to idle mode and unload the
-      disk heads, and an accelerometer device. It has no effect on SSD devices!
-    '';
-
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39785bc15551..8db397800e2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7202,10 +7202,6 @@ with pkgs;
 
   libffado = ffado;
 
-  freefall = callPackage ../os-specific/linux/freefall {
-    inherit (linuxPackages) kernel;
-  };
-
   fusePackages = dontRecurseIntoAttrs (
     callPackage ../os-specific/linux/fuse {
       util-linux = util-linuxMinimal;
