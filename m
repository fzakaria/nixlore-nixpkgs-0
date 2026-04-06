From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] guestfs-tools: 1.52.3 -> 1.54.0
Date: Mon, 06 Apr 2026 20:26:20 +0000
Message-ID: <507367.patch.21769fb19ee7@nixpkgs.nixlore.dev>
In-Reply-To: <507367@nixpkgs.nixlore.dev>
References: <507367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507367/commits/21769fb19ee7600e44d271462ab24035ebfec4c8
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Wrap virt-* binaries with qemu in PATH so libguestfs can find
  qemu-img at runtime.
- Add json-c dependency (new in 1.54).
- Patch app2_spare1 -> app2_class for libguestfs 1.58 compatibility.
  https://github.com/libguestfs/guestfs-tools/issues/28
- Add extraWrapArgs attr for composable wrapper customisation by
  downstream overrides without double-wrapping.
---
 .../gu/guestfs-tools/fix-app2-spare1.patch    | 11 ++++++
 pkgs/by-name/gu/guestfs-tools/package.nix     | 34 ++++++++++++++++---
 2 files changed, 41 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/gu/guestfs-tools/fix-app2-spare1.patch

diff --git a/pkgs/by-name/gu/guestfs-tools/fix-app2-spare1.patch b/pkgs/by-name/gu/guestfs-tools/fix-app2-spare1.patch
new file mode 100644
index 000000000000..4487feb63080
--- /dev/null
+++ b/pkgs/by-name/gu/guestfs-tools/fix-app2-spare1.patch
@@ -0,0 +1,11 @@
+--- a/common/structs/structs-print.c
++++ b/common/structs/structs-print.c
+@@ -63,7 +63,7 @@
+   fprintf (dest, "%sapp2_source_package: %s%s", indent, application2->app2_source_package, linesep);
+   fprintf (dest, "%sapp2_summary: %s%s", indent, application2->app2_summary, linesep);
+   fprintf (dest, "%sapp2_description: %s%s", indent, application2->app2_description, linesep);
+-  fprintf (dest, "%sapp2_spare1: %s%s", indent, application2->app2_spare1, linesep);
++  fprintf (dest, "%sapp2_class: %s%s", indent, application2->app2_class, linesep);
+   fprintf (dest, "%sapp2_spare2: %s%s", indent, application2->app2_spare2, linesep);
+   fprintf (dest, "%sapp2_spare3: %s%s", indent, application2->app2_spare3, linesep);
+   fprintf (dest, "%sapp2_spare4: %s%s", indent, application2->app2_spare4, linesep);
diff --git a/pkgs/by-name/gu/guestfs-tools/package.nix b/pkgs/by-name/gu/guestfs-tools/package.nix
index f1354419c178..9518afee1c41 100644
--- a/pkgs/by-name/gu/guestfs-tools/package.nix
+++ b/pkgs/by-name/gu/guestfs-tools/package.nix
@@ -13,6 +13,7 @@
   gnupg,
   hivex,
   jansson,
+  json_c,
   libguestfs-with-appliance,
   libosinfo,
   libvirt,
@@ -31,11 +32,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guestfs-tools";
-  version = "1.52.3";
+  version = "1.54.0";
 
   src = fetchurl {
     url = "https://download.libguestfs.org/guestfs-tools/${lib.versions.majorMinor finalAttrs.version}-stable/guestfs-tools-${finalAttrs.version}.tar.gz";
-    hash = "sha256-0xLCwj6TXU5b+tUewhKE9X0E+FN0MpX6+V+WHFxmiEc=";
+    hash = "sha256-m27742X3r+RGSe2YO7RWSYW1I/iLQau4wrDeFZiGj6I=";
   };
 
   nativeBuildInputs = [
@@ -66,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     hivex
     jansson
+    json_c
     libguestfs-with-appliance
     libosinfo
     libvirt
@@ -76,6 +78,12 @@ stdenv.mkDerivation (finalAttrs: {
     xz
   ];
 
+  patches = [
+    # Fix build against libguestfs >= 1.58 where app2_spare1 was
+    # renamed to app2_class. https://github.com/libguestfs/guestfs-tools/issues/28
+    ./fix-app2-spare1.patch
+  ];
+
   postPatch = ''
     # If it uses the executable name, then there's nothing we can do
     # when wrapping to stop it looking in
@@ -98,6 +106,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # Extra arguments appended to every wrapProgram call. Overridable by
+  # downstream packages (e.g. guestfs-tools-nix) to inject additional
+  # PATH entries or environment variables without double-wrapping.
+  extraWrapArgs = [ ];
+
   postInstall = ''
     wrapProgram $out/bin/virt-builder \
       --argv0 virt-builder \
@@ -105,10 +118,13 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           curl
           gnupg
+          qemu
         ]
       }:$out/bin \
-      --suffix VIRT_BUILDER_DIRS : /etc:$out/etc
+      --suffix VIRT_BUILDER_DIRS : /etc:$out/etc \
+      ${lib.escapeShellArgs finalAttrs.extraWrapArgs}
     wrapProgram $out/bin/virt-win-reg \
+      --prefix PATH : ${qemu}/bin \
       --prefix PERL5LIB : ${
         with perlPackages;
         makeFullPerlPath [
@@ -116,7 +132,17 @@ stdenv.mkDerivation (finalAttrs: {
           libintl-perl
           libguestfs-with-appliance
         ]
-      }
+      } \
+      ${lib.escapeShellArgs finalAttrs.extraWrapArgs}
+
+    # Wrap remaining binaries so libguestfs can find qemu-img at runtime
+    for f in $out/bin/virt-*; do
+      case "$(basename "$f")" in
+        virt-builder|virt-win-reg) continue ;;
+      esac
+      wrapProgram "$f" --prefix PATH : ${qemu}/bin \
+        ${lib.escapeShellArgs finalAttrs.extraWrapArgs}
+    done
   '';
 
   passthru.updateScript = gitUpdater {
