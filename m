From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] guestfs-tools: 1.52.3 -> 1.54.0
Date: Sat, 04 Apr 2026 07:29:32 +0000
Message-ID: <506530.patch.2898c83efecc@nixpkgs.nixlore.dev>
In-Reply-To: <506530@nixpkgs.nixlore.dev>
References: <506530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506530/commits/2898c83efecc8936d5e941054d76de4cbdd9ae01
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guestfs-tools-libguestfs-1.58-compat.patch      | 13 +++++++++++++
 pkgs/by-name/gu/guestfs-tools/package.nix           | 11 +++++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gu/guestfs-tools/guestfs-tools-libguestfs-1.58-compat.patch

diff --git a/pkgs/by-name/gu/guestfs-tools/guestfs-tools-libguestfs-1.58-compat.patch b/pkgs/by-name/gu/guestfs-tools/guestfs-tools-libguestfs-1.58-compat.patch
new file mode 100644
index 000000000000..797deb354d72
--- /dev/null
+++ b/pkgs/by-name/gu/guestfs-tools/guestfs-tools-libguestfs-1.58-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/common/structs/structs-print.c b/common/structs/structs-print.c
+index d4b3a89..7f746db 100644
+--- a/common/structs/structs-print.c
++++ b/common/structs/structs-print.c
+@@ -63,7 +63,7 @@ guestfs_int_print_application2_indent (struct guestfs_application2 *application
+   fprintf (dest, "%sapp2_release: %s%s", indent, application2->app2_release, linesep);
+   fprintf (dest, "%sapp2_summary: %s%s", indent, application2->app2_summary, linesep);
+   fprintf (dest, "%sapp2_description: %s%s", indent, application2->app2_description, linesep);
+-  fprintf (dest, "%sapp2_spare1: %s%s", indent, application2->app2_spare1, linesep);
++  fprintf (dest, "%sapp2_class: %s%s", indent, application2->app2_class, linesep);
+   fprintf (dest, "%sapp2_spare2: %s%s", indent, application2->app2_spare2, linesep);
+   fprintf (dest, "%sapp2_spare3: %s%s", indent, application2->app2_spare3, linesep);
+   fprintf (dest, "%sapp2_spare4: %s%s", indent, application2->app2_spare4, linesep);
diff --git a/pkgs/by-name/gu/guestfs-tools/package.nix b/pkgs/by-name/gu/guestfs-tools/package.nix
index f1354419c178..e688dcef8e5b 100644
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
@@ -84,6 +86,11 @@ stdenv.mkDerivation (finalAttrs: {
         --replace Sys.executable_name '(Array.get Sys.argv 0)'
   '';
 
+  patches = [
+    # https://github.com/libguestfs/guestfs-tools/issues/28
+    ./guestfs-tools-libguestfs-1.58-compat.patch
+  ];
+
   preConfigure = ''
     patchShebangs ocaml-dep.sh.in ocaml-link.sh.in run.in
   '';
