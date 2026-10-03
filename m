From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for virtualization and container tools
Date: Sat, 03 Oct 2026 13:43:45 +0000
Message-ID: <569814.patch.276a90dfafa9@nixpkgs.nixlore.dev>
In-Reply-To: <569814@nixpkgs.nixlore.dev>
References: <569814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569814/commits/276a90dfafa9d199db233f179e1eb17536fd7806
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 6 +++---
 pkgs/by-name/po/podman/package.nix                  | 6 +++---
 pkgs/by-name/rp/rpm-ostree/package.nix              | 4 ++--
 pkgs/by-name/sp/spice-vdagent/package.nix           | 4 ++--
 pkgs/by-name/xp/xpra/package.nix                    | 4 ++--
 pkgs/by-name/yo/youki/package.nix                   | 4 ++--
 6 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index a4c52eff71b6..ef25ff110dd1 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -52,8 +52,8 @@ let
       nixosTests,
       clientOnly ? !stdenv.hostPlatform.isLinux,
       symlinkJoin,
-      withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-      systemd,
+      withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+      systemdLibs,
       withBtrfs ? stdenv.hostPlatform.isLinux,
       btrfs-progs,
       withLvm ? stdenv.hostPlatform.isLinux,
@@ -188,7 +188,7 @@ let
           ++ lib.optionals (lib.versionAtLeast version "29.0.0") [ nftables ]
           ++ lib.optionals withLvm [ lvm2 ]
           ++ lib.optionals withBtrfs [ btrfs-progs ]
-          ++ lib.optionals withSystemd [ systemd ]
+          ++ lib.optionals withSystemd [ systemdLibs ]
           ++ lib.optionals withSeccomp [ libseccomp ];
 
           postPatch = ''
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index e52c88427a2c..3e3c4c3a10a5 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -12,7 +12,7 @@
   libseccomp,
   libselinux,
   # TODO: investigate why changing from `systemd` to `systemdMinimal` breaks `podman logs`
-  systemd,
+  systemdLibs,
   nixosTests,
   python3,
   makeBinaryWrapper,
@@ -82,7 +82,7 @@ buildGoModule (finalAttrs: {
     libapparmor
     libseccomp
     libselinux
-    systemd
+    systemdLibs
   ];
 
   env = {
@@ -134,7 +134,7 @@ buildGoModule (finalAttrs: {
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     RPATH=$(patchelf --print-rpath $out/bin/.podman-wrapped)
-    patchelf --set-rpath "${lib.makeLibraryPath [ systemd ]}":$RPATH $out/bin/.podman-wrapped
+    patchelf --set-rpath "${lib.makeLibraryPath [ systemdLibs ]}":$RPATH $out/bin/.podman-wrapped
     substituteInPlace "$out/share/systemd/user/podman-user-wait-network-online.service" \
       --replace-fail sleep '${coreutils}/bin/sleep' \
       --replace-fail /bin/sh '${runtimeShell}'
diff --git a/pkgs/by-name/rp/rpm-ostree/package.nix b/pkgs/by-name/rp/rpm-ostree/package.nix
index 2692782f7cd6..daed8b5d9b1c 100644
--- a/pkgs/by-name/rp/rpm-ostree/package.nix
+++ b/pkgs/by-name/rp/rpm-ostree/package.nix
@@ -22,7 +22,7 @@
   cmake,
   libcap,
   glib,
-  systemd,
+  systemdLibs,
   json-glib,
   libarchive,
   libsolv,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     ostree
     rpm
     glib
-    systemd
+    systemdLibs
     polkit
     bubblewrap
     json-glib
diff --git a/pkgs/by-name/sp/spice-vdagent/package.nix b/pkgs/by-name/sp/spice-vdagent/package.nix
index 48ca54f12f46..bae31156939b 100644
--- a/pkgs/by-name/sp/spice-vdagent/package.nix
+++ b/pkgs/by-name/sp/spice-vdagent/package.nix
@@ -14,7 +14,7 @@
   libxfixes,
   dbus,
   libdrm,
-  systemd,
+  systemdLibs,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "spice-vdagent";
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxfixes
     dbus
-    systemd
+    systemdLibs
   ];
 
   # fix build w/ glibc-2.44
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 007882710ac1..70c6c5986b38 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -22,7 +22,7 @@
   librsvg,
   libvpx,
   libwebp,
-  systemd,
+  systemdLibs,
   lz4,
   nv-codec-headers-10,
   nvidia_x11 ? null,
@@ -185,7 +185,7 @@ effectiveBuildPythonApplication rec {
     openh264
     libyuv
     xxhash
-    systemd
+    systemdLibs
   ]
   ++ lib.optionals withNvenc [
     nvencHeaders
diff --git a/pkgs/by-name/yo/youki/package.nix b/pkgs/by-name/yo/youki/package.nix
index 661ceee52911..f65974d6a726 100644
--- a/pkgs/by-name/yo/youki/package.nix
+++ b/pkgs/by-name/yo/youki/package.nix
@@ -7,7 +7,7 @@
   getconf,
   dbus,
   libseccomp,
-  systemd,
+  systemdLibs,
   stdenv,
 }:
 
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     dbus
     libseccomp
-    systemd
+    systemdLibs
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
