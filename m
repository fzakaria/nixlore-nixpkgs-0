From: "FazalAAli" <fazal.ali.contact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] surfshark: Remove un-necessary comments, combine deps, use shebangs, no sed
Date: Wed, 11 Mar 2026 00:14:23 +0000
Message-ID: <498676.patch.f6d3bf38dd7a@nixpkgs.nixlore.dev>
In-Reply-To: <498676@nixpkgs.nixlore.dev>
References: <498676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676/commits/f6d3bf38dd7ade348d90924e7dbf8be780ad53fc
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/surfshark.nix | 11 +-----
 pkgs/by-name/su/surfshark/package.nix         | 39 ++++++++-----------
 2 files changed, 18 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/networking/surfshark.nix b/nixos/modules/services/networking/surfshark.nix
index f201da7be2be..4bf0db8c0b0f 100644
--- a/nixos/modules/services/networking/surfshark.nix
+++ b/nixos/modules/services/networking/surfshark.nix
@@ -16,11 +16,10 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
-    # Install the systemd units shipped inside the package
     systemd.packages = [ cfg.package ];
 
-    # surfsharkd2 — system daemon (manages VPN tunnels via openvpn/wireguard)
     systemd.services.surfsharkd2 = {
+      serviceConfig.Description = "surfsharkd — per-user daemon (IPC bridge between GUI and system daemon)";
       wantedBy = [ "multi-user.target" ];
       path = with pkgs; [
         coreutils
@@ -30,14 +29,6 @@ in
       ];
     };
 
-    # surfsharkd — per-user daemon (IPC bridge between GUI and system daemon)
-    systemd.user.services.surfsharkd = {
-      wantedBy = [ "default.target" ];
-      environment = {
-        # Required by the GJS daemon to import the NetworkManager typelib
-        GI_TYPELIB_PATH = "${pkgs.networkmanager}/lib/girepository-1.0";
-      };
-    };
   };
 
   meta.maintainers = with lib.maintainers; [ FazalAAli ];
diff --git a/pkgs/by-name/su/surfshark/package.nix b/pkgs/by-name/su/surfshark/package.nix
index 710b8c98bf2e..101eae50e5e0 100644
--- a/pkgs/by-name/su/surfshark/package.nix
+++ b/pkgs/by-name/su/surfshark/package.nix
@@ -37,16 +37,6 @@
   libxtst,
 }:
 let
-  xorgDeps = [
-    libx11
-    libxcb
-    libxcomposite
-    libxdamage
-    libxext
-    libxfixes
-    libxrandr
-    libxtst
-  ];
 
   deps = [
     glib
@@ -65,8 +55,15 @@ let
     libnotify
     mesa
     vulkan-loader
-  ]
-  ++ xorgDeps;
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxtst
+  ];
 
   libPath = lib.makeLibraryPath (deps ++ [ (lib.getLib systemd) ]);
   binPath = lib.makeBinPath [
@@ -88,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoPatchelfHook
     dpkg
+    gjs
     makeBinaryWrapper
   ];
 
@@ -97,7 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
   dontBuild = true;
-  dontStrip = true;
 
   installPhase = ''
     runHook preInstall
@@ -120,17 +117,15 @@ stdenv.mkDerivation (finalAttrs: {
     substitute usr/lib/systemd/user/surfsharkd.service $out/lib/systemd/user/surfsharkd.service \
       --replace-fail "/opt/Surfshark" "$out/share/surfshark"
 
-    # Patch GJS shebang and make daemon scripts executable
-    for js in surfsharkd.js surfsharkd2.js; do
-      daemon="$out/share/surfshark/resources/dist/resources/$js"
-      substituteInPlace "$daemon" \
-        --replace-fail "#!/usr/bin/gjs" "#!${gjs}/bin/gjs"
-      chmod +x "$daemon"
-    done
+    # Make daemon scripts executable
+    chmod +x $out/share/surfshark/resources/dist/resources/surfsharkd*.js
+
+    # Patch shebangs
+    patchShebangs $out/share/surfshark/resources/dist/resources
 
     # Fix .desktop Exec path
-    sed -i "s|Exec=/opt/Surfshark/surfshark|Exec=$out/bin/surfshark|" \
-      $out/share/applications/surfshark.desktop
+    substituteInPlace $out/share/applications/surfshark.desktop \
+      --replace-fail "Exec=/opt/Surfshark/surfshark" "Exec=$out/bin/surfshark"
 
     # Vulkan loader symlink (so bundled ANGLE finds libvulkan)
     ln -sf ${lib.getLib vulkan-loader}/lib/libvulkan.so.1 \
