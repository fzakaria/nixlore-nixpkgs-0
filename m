From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] OVMF{,-xen}: improve base derivation and remove overrideAttrs usage
Date: Thu, 21 May 2026 15:15:06 +0000
Message-ID: <522690.patch.0ff6f9616a3d@nixpkgs.nixlore.dev>
In-Reply-To: <522690@nixpkgs.nixlore.dev>
References: <522690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522690/commits/0ff6f9616a3d8a015a04ab62e9ba986ff75073e4
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../virtualization/OVMF/default.nix           | 28 +++++++++++++------
 pkgs/by-name/ov/OVMF-xen/package.nix          | 16 +++--------
 2 files changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 8435e824b843..e24988f9b83a 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -14,6 +14,7 @@
   qemu,
   dosfstools,
   mtools,
+
   fdSize2MB ? false,
   fdSize4MB ? secureBoot,
   secureBoot ? false,
@@ -38,6 +39,7 @@
   # Usually, this option is broken, do not use it except if you know what you are
   # doing.
   sourceDebug ? false,
+
   projectDscPath ?
     {
       x86_64 = "OvmfPkg/OvmfPkgX64.dsc";
@@ -56,11 +58,22 @@
     }
     .${stdenv.hostPlatform.parsed.cpu.name}
       or (throw "Unsupported OVMF `fwPrefix` on ${stdenv.hostPlatform.parsed.cpu.name}"),
+
+  metaDescription ? "Sample UEFI firmware for QEMU and KVM",
   metaPlatforms ? lib.subtractLists lib.platforms.i686 edk2.meta.platforms,
+  metaMaintainers ? (
+    with lib.maintainers;
+    [
+      adamcstephens
+      mjoerg
+      raitobezarius
+      sigmasquadron
+    ]
+  ),
+  metaTeams ? [ ],
 }:
 
 let
-
   platformSpecific = {
     x86_64.msVarsArgs = {
       flavor = "OVMF_4M";
@@ -96,7 +109,6 @@ let
   };
 
   buildPrefix = "Build/*/*";
-
 in
 
 assert msVarsTemplate -> fdSize4MB;
@@ -129,7 +141,9 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     dosfstools
     mtools
   ];
+
   strictDeps = true;
+  __structuredAttrs = true;
 
   hardeningDisable = [
     "format"
@@ -264,15 +278,11 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     };
 
   meta = {
-    description = "Sample UEFI firmware for QEMU and KVM";
+    description = metaDescription;
     homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
     license = lib.licenses.bsd2;
     platforms = metaPlatforms;
-    maintainers = with lib.maintainers; [
-      adamcstephens
-      raitobezarius
-      mjoerg
-      sigmasquadron
-    ];
+    teams = metaTeams;
+    maintainers = metaMaintainers;
   };
 })
diff --git a/pkgs/by-name/ov/OVMF-xen/package.nix b/pkgs/by-name/ov/OVMF-xen/package.nix
index 2b985e22c141..23f272946950 100644
--- a/pkgs/by-name/ov/OVMF-xen/package.nix
+++ b/pkgs/by-name/ov/OVMF-xen/package.nix
@@ -1,17 +1,9 @@
 { lib, OVMF }:
 
-(OVMF.override {
+OVMF.override {
   projectDscPath = "OvmfPkg/OvmfXen.dsc";
   fwPrefix = "OVMF";
+  metaDescription = "Sample UEFI firmware for Xen guests";
+  metaTeams = [ lib.teams.xen ];
   metaPlatforms = builtins.filter (lib.hasPrefix "x86_64-") OVMF.meta.platforms;
-}).overrideAttrs
-  (oldAttrs: {
-    __structuredAttrs = true;
-
-    pname = "OVMF-xen";
-
-    meta = oldAttrs.meta // {
-      description = "Sample UEFI firmware for Xen guests";
-      teams = [ lib.teams.xen ];
-    };
-  })
+}
