From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libguestfs-with-appliance: switch fixed appliance from `libguestfs-appliance-fedora` to `libguestfs-appliance-nixos`
Date: Thu, 27 Nov 2025 12:22:15 +0000
Message-ID: <465581.patch.719c6079319b@nixpkgs.nixlore.dev>
In-Reply-To: <465581@nixpkgs.nixlore.dev>
References: <465581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465581/commits/719c6079319b0490f932d00198e16180be276e03
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libguestfs-with-appliance/package.nix  | 26 ++-----------------
 pkgs/by-name/li/libguestfs/package.nix        | 25 +++++++++++++++---
 2 files changed, 23 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs-with-appliance/package.nix b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
index b8764514a3ee..7584db1ad284 100644
--- a/pkgs/by-name/li/libguestfs-with-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
@@ -1,28 +1,6 @@
 {
-  lib,
   libguestfs,
-  libguestfs-appliance-fedora,
+  libguestfs-appliance-nixos,
 }:
 
-let
-  appliance = libguestfs-appliance-fedora;
-  # check explicit forward compatibility declaration:
-  # then do not warn if older appliance if known to work fine with newer libguestfs
-  libguestfsCompatible =
-    if lib.hasAttr "libguestfsCompatible" appliance then
-      appliance.libguestfsCompatible libguestfs
-    else
-      false;
-in
-# https://github.com/NixOS/nixpkgs/issues/280881
-lib.warnIf
-  (
-    builtins.compareVersions (lib.versions.majorMinor libguestfs.version) (
-      lib.versions.majorMinor appliance.version
-    ) > 0
-    && !libguestfsCompatible
-  )
-  "libguestfs has a different version than ${appliance.pname} (${libguestfs.version} > ${appliance.version}), runtime errors may occur!"
-
-  libguestfs.override
-  { inherit appliance; }
+libguestfs.override { appliance = libguestfs-appliance-nixos; }
diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index de1c64979b86..749244f7ec82 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -149,9 +149,24 @@ stdenv.mkDerivation (finalAttrs: {
 
     mv "$out/lib/ocaml/guestfs" "$OCAMLFIND_DESTDIR/guestfs"
     for bin in $out/bin/*; do
-      wrapProgram "$bin" \
-        --prefix PATH     : "$out/bin:${hivex}/bin:${qemu}/bin" \
-        --prefix PERL5LIB : "$out/${perlPackages.perl.libPrefix}"
+      ${
+        # the fixed appliance built from NixOS requires `init=` to be
+        # specified for a successful boot and unlike FHS systems, we
+        # cannot use `init=/` so this is our way of specifying `init=`
+        if (appliance ? appendToCmdline) then
+          ''
+            wrapProgram "$bin" \
+              --prefix PATH     : "$out/bin:${hivex}/bin:${qemu}/bin" \
+              --prefix PERL5LIB : "$out/${perlPackages.perl.libPrefix}" \
+              --set LIBGUESTFS_APPEND "${appliance.appendToCmdline}"
+          ''
+        else
+          ''
+            wrapProgram "$bin" \
+              --prefix PATH     : "$out/bin:${hivex}/bin:${qemu}/bin" \
+              --prefix PERL5LIB : "$out/${perlPackages.perl.libPrefix}"
+          ''
+      }
     done
   '';
 
@@ -169,7 +184,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${qemu}/bin/qemu-img create -f qcow2 disk1.img 10G
 
-    $out/bin/guestfish <<'EOF'
+    # set `LIBGUESTFS_DEBUG` and `LIBGUESTFS_TRACE` to debug any
+    # potential issues caused by updates/changes to/in the appliance
+    LIBGUESTFS_DEBUG=1 LIBGUESTFS_TRACE=1 $out/bin/guestfish <<'EOF'
     add-drive disk1.img
     run
     list-filesystems
