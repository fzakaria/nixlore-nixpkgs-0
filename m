From: "Nikita Denissov" <n.denissov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cloudflare-warp: 2026.3.846.0 -> 2026.6.836.0
Date: Thu, 16 Jul 2026 12:16:25 +0000
Message-ID: <542553.patch.5207a59834f5@nixpkgs.nixlore.dev>
In-Reply-To: <542553@nixpkgs.nixlore.dev>
References: <542553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542553/commits/5207a59834f532ab1e17d011c49c8db76b9305e8
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also bumps macOS/Darwin version from 2026.3.846.0 to 2026.6.822.0.

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 183 +++++++++++++++++---
 1 file changed, 161 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index 809f6f028740..b15dc0821ae3 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -9,6 +9,9 @@
   dpkg,
   fetchurl,
   gtk3,
+  glib,
+  iproute2,
+  iptables,
   libpcap,
   makeDesktopItem,
   makeWrapper,
@@ -22,28 +25,84 @@
   common-updater-scripts,
   xar,
   cpio,
+  libayatana-appindicator,
+  libappindicator-gtk3,
+  libdbusmenu-gtk3,
+  hicolor-icon-theme,
+  webkitgtk_4_1,
+  tpm2-tss,
+  procps,
+  kmod,
+  openresolv,
+  systemd,
+  coreutils,
+  libGL,
+  libepoxy,
+  libxkbcommon,
+  wayland,
+  libnotify,
+  xdg-utils,
+  gsettings-desktop-schemas,
+  wireguard-tools,
   headless ? false,
 }:
 
 let
-  version = "2026.3.846.0";
+  linuxVersion = "2026.6.836.0";
+  darwinVersion = "2026.6.822.0";
+
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/cloudflare-warp_${version}_amd64.deb";
-      hash = "sha256-1SKTK0QW+3CcqBLqHbIsPny/6ekyjZe9qRcjYOMnR58=";
+      url = "https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/cloudflare-warp_${linuxVersion}_amd64.deb";
+      hash = "sha256-V4y9pZuXAV+Qz3hkj2v5LUAtW3tjADa7FH5PRTZZqb0=";
     };
     aarch64-linux = fetchurl {
-      url = "https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/cloudflare-warp_${version}_arm64.deb";
-      hash = "sha256-0zYsyZbX8qq/P+GHW4UHSTy2OsDa4fJAVjHcRbpHtSc=";
+      url = "https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/cloudflare-warp_${linuxVersion}_arm64.deb";
+      hash = "sha256-f5nH8Jy1veO49xMEcA+Jf4697axVgJikF2QxmhGLnHs=";
     };
     aarch64-darwin = fetchurl {
-      url = "https://downloads.cloudflareclient.com/v1/download/macos/version/${version}";
-      hash = "sha256-cDmoM0nIYYQyurJeeiVSX0IWJdIY0pVLmjIae5mEXI4=";
+      url = "https://downloads.cloudflareclient.com/v1/download/macos/version/${darwinVersion}";
+      hash = "sha256-YBgj5LPCpVt6n5FK3RvMG4oKScHHdi0TGYweyIAa78c=";
     };
   };
+
+  daemonPath = lib.makeBinPath [
+    iproute2
+    iptables
+    nftables
+    procps
+    kmod
+    openresolv
+    systemd
+    dbus
+    coreutils
+    wireguard-tools
+  ];
+
+  guiPath = lib.makeBinPath [
+    xdg-utils
+    dbus
+    coreutils
+    iproute2
+  ];
+  guiLibs = lib.makeLibraryPath [
+    libGL
+    libepoxy
+    libxkbcommon
+    wayland
+    libayatana-appindicator
+    libappindicator-gtk3
+    libdbusmenu-gtk3
+    libnotify
+    gtk3
+    glib
+    nss
+  ];
+  guiXdgDirs = "${gtk3}/share/gsettings-schemas/${gtk3.name}:${glib.out}/share/glib-2.0/schemas:${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${hicolor-icon-theme}/share";
+
 in
 stdenv.mkDerivation (finalAttrs: {
-  inherit version;
+  version = if stdenv.hostPlatform.isDarwin then darwinVersion else linuxVersion;
 
   pname = "cloudflare-warp" + lib.optionalString headless "-headless";
 
@@ -74,10 +133,21 @@ stdenv.mkDerivation (finalAttrs: {
       libpcap
       openssl
       nss
+      glib
       (lib.getLib stdenv.cc.cc)
     ]
     ++ lib.optionals (!headless) [
       gtk3
+      libayatana-appindicator
+      libappindicator-gtk3
+      libdbusmenu-gtk3
+      webkitgtk_4_1
+      tpm2-tss
+      libGL
+      libepoxy
+      libxkbcommon
+      wayland
+      libnotify
     ]
   );
 
@@ -100,13 +170,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   autoPatchelfIgnoreMissingDeps = [
     "libpcap.so.0.8"
+    "libjvm.so"
   ];
 
   unpackPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
     runHook preUnpack
 
     xar -xf $src
-    zcat < Cloudflare_WARP_${version}.pkg/Payload | cpio -i
+    zcat < Cloudflare_WARP_${darwinVersion}.pkg/Payload | cpio -i
 
     runHook postUnpack
   '';
@@ -135,36 +206,102 @@ stdenv.mkDerivation (finalAttrs: {
         mv etc $out
         patchelf --replace-needed libpcap.so.0.8 ${libpcap}/lib/libpcap.so $out/bin/warp-dex
         mv lib/systemd/system $out/lib/systemd/
+
         substituteInPlace $out/lib/systemd/system/warp-svc.service \
-          --replace-fail "ExecStart=" "ExecStart=$out"
+          --replace-fail "ExecStart=/bin/warp-svc" "ExecStart=$out/bin/warp-svc"
+
         ${lib.optionalString (!headless) ''
-          substituteInPlace $out/lib/systemd/user/warp-taskbar.service \
-            --replace-fail "ExecStart=" "ExecStart=$out" \
-            --replace-fail "BindsTo=" "PartOf="
+          ln -sf $out/lib/warp/warp-taskbar $out/bin/warp-taskbar
 
-          cat >>$out/lib/systemd/user/warp-taskbar.service <<EOF
+          substituteInPlace $out/lib/systemd/user/warp-taskbar.service \
+            --replace-fail "ExecStart=/bin/warp-taskbar" "ExecStart=$out/bin/warp-taskbar"
 
-          [Service]
-          BindReadOnlyPaths=$out:/usr:
-          EOF
+          # Fix paths in D-Bus services and Desktop entries
+          for file in $out/share/applications/*.desktop $out/share/dbus-1/services/*.service; do
+            substituteInPlace "$file" \
+              --replace-quiet "/usr/lib/warp/warp-taskbar" "$out/bin/warp-taskbar" \
+              --replace-quiet "/bin/warp-taskbar" "$out/bin/warp-taskbar" \
+              --replace-quiet "Exec=warp-taskbar" "Exec=$out/bin/warp-taskbar"
+          done
         ''}
+
         ${lib.optionalString headless ''
-          # For headless version, remove GUI components
           rm $out/bin/warp-taskbar
           rm -r $out/lib/systemd/user
           rm -r $out/etc
           rm -r $out/share/applications
           rm -r $out/share/icons
-          rm -r $out/share/warp
+          rm -rf $out/lib/warp
         ''}
 
+        mkdir -p $out/libexec
+
+        # Patch hardcoded absolute paths in binaries
+        for bin in $out/bin/warp-svc $out/bin/warp-cli $out/bin/warp-dex; do
+          sed -i 's|/usr/sbin/ip6tables-restore|warp_ip6tables_restore_2___|g' $bin
+          ln -sf ${iptables}/bin/ip6tables-restore $out/libexec/warp_ip6tables_restore_2___ || true
+
+          sed -i 's|/usr/sbin/iptables-restore|warp_iptables_restore_2___|g' $bin
+          ln -sf ${iptables}/bin/iptables-restore $out/libexec/warp_iptables_restore_2___ || true
+
+          sed -i 's|/sbin/ip6tables-restore|warp_ip6tables_restore1|g' $bin
+          ln -sf ${iptables}/bin/ip6tables-restore $out/libexec/warp_ip6tables_restore1 || true
+
+          sed -i 's|/sbin/iptables-restore|warp_iptables_restore1|g' $bin
+          ln -sf ${iptables}/bin/iptables-restore $out/libexec/warp_iptables_restore1 || true
+
+          sed -i 's|/usr/sbin/ip6tables|warp_ip6tables_2___|g' $bin
+          ln -sf ${iptables}/bin/ip6tables $out/libexec/warp_ip6tables_2___ || true
+
+          sed -i 's|/usr/bin/resolvectl|warp_resolvectl____|g' $bin
+          ln -sf ${systemd}/bin/resolvectl $out/libexec/warp_resolvectl____ || true
+
+          sed -i 's|/usr/sbin/iptables|warp_iptables_2___|g' $bin
+          ln -sf ${iptables}/bin/iptables $out/libexec/warp_iptables_2___ || true
+
+          sed -i 's|/sbin/resolvconf|warp_resolvconf_|g' $bin
+          ln -sf ${openresolv}/bin/resolvconf $out/libexec/warp_resolvconf_ || true
+
+          sed -i 's|/sbin/ip6tables|warp_ip6tables1|g' $bin
+          ln -sf ${iptables}/bin/ip6tables $out/libexec/warp_ip6tables1 || true
+
+          sed -i 's|/sbin/iptables|warp_iptables1|g' $bin
+          ln -sf ${iptables}/bin/iptables $out/libexec/warp_iptables1 || true
+
+          sed -i 's|/sbin/modprobe|warp_modprobe1|g' $bin
+          ln -sf ${kmod}/bin/modprobe $out/libexec/warp_modprobe1 || true
+
+          sed -i 's|/usr/sbin/nft|warp_nft_1___|g' $bin
+          ln -sf ${nftables}/bin/nft $out/libexec/warp_nft_1___ || true
+
+          sed -i 's|/sbin/sysctl|warp_sysctl1|g' $bin
+          ln -sf ${procps}/bin/sysctl $out/libexec/warp_sysctl1 || true
+
+          sed -i 's|/sbin/nft|warp_nft_|g' $bin
+          ln -sf ${nftables}/bin/nft $out/libexec/warp_nft_ || true
+
+          sed -i 's|/sbin/ip|warp_ip_|g' $bin
+          ln -sf ${iproute2}/bin/ip $out/libexec/warp_ip_ || true
+
+          sed -i 's|/bin/ip|warp_ip|g' $bin
+          ln -sf ${iproute2}/bin/ip $out/libexec/warp_ip || true
+        done
+
         runHook postInstall
       '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/warp-svc --prefix PATH : ${lib.makeBinPath [ nftables ]}
+    wrapProgram $out/bin/warp-svc \
+      --prefix PATH : $out/libexec:${daemonPath}
+
     ${lib.optionalString (!headless) ''
-      wrapProgram $out/bin/warp-cli --prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}
+      wrapProgram $out/bin/warp-cli \
+        --prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}
+
+      wrapProgram $out/lib/warp/warp-taskbar \
+        --prefix PATH : $out/bin:${guiPath} \
+        --prefix LD_LIBRARY_PATH : $out/lib/warp/lib:${guiLibs} \
+        --prefix XDG_DATA_DIRS : $out/share:${guiXdgDirs}
     ''}
   '';
 
@@ -198,7 +335,9 @@ stdenv.mkDerivation (finalAttrs: {
             rg '([^/]+)\.yaml\b' --only-matching --replace '$1'
         )"
 
-        for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
+        # Darwin is excluded because its upstream versions differ from Linux.
+        # This script is designed specifically to track and verify the linux/ga release directory.
+        for platform in x86_64-linux aarch64-linux; do
           update-source-version "${finalAttrs.pname}" "$new_version" --ignore-same-version --source-key="sources.$platform"
         done
       '';
