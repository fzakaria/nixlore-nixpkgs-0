From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale.gui: init at 1.94.1; move from tailscale-gui
Date: Wed, 28 Jan 2026 20:48:35 +0000
Message-ID: <484852.patch.946ace52047a@nixpkgs.nixlore.dev>
In-Reply-To: <484852@nixpkgs.nixlore.dev>
References: <484852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484852/commits/946ace52047a28407d6eaab913ef9e6335029c0f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale-gui/package.nix | 51 ----------------------
 pkgs/by-name/ta/tailscale/gui.nix         | 52 +++++++++++++++++++++++
 pkgs/by-name/ta/tailscale/package.nix     | 15 +++++--
 pkgs/top-level/aliases.nix                |  1 +
 4 files changed, 64 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/ta/tailscale-gui/package.nix
 create mode 100644 pkgs/by-name/ta/tailscale/gui.nix

diff --git a/pkgs/by-name/ta/tailscale-gui/package.nix b/pkgs/by-name/ta/tailscale-gui/package.nix
deleted file mode 100644
index 214d6a6d3137..000000000000
--- a/pkgs/by-name/ta/tailscale-gui/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  xar,
-  cpio,
-  pbzx,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "tailscale-gui";
-  version = "1.92.3";
-
-  src = fetchurl {
-    url = "https://pkgs.tailscale.com/stable/Tailscale-${finalAttrs.version}-macos.pkg";
-    hash = "sha256-K5tJHyFhqnxV4KHzr7YOHRoH33vk+dq+EVWyUo88nuI=";
-  };
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [
-    xar
-    cpio
-    pbzx
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    xar -xf $src
-    cd Distribution.pkg
-    pbzx -n Payload | cpio -i
-
-    mkdir -p $out/Applications/Tailscale.app
-    mkdir -p $out/bin
-
-    cp -R Contents $out/Applications/Tailscale.app/
-    ln -s "$out/Applications/Tailscale.app/Contents/MacOS/Tailscale" "$out/bin/tailscale"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Tailscale GUI client for macOS";
-    homepage = "https://tailscale.com";
-    changelog = "https://tailscale.com/changelog#client";
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ anish ];
-    platforms = lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/ta/tailscale/gui.nix b/pkgs/by-name/ta/tailscale/gui.nix
new file mode 100644
index 000000000000..06ebb79649b4
--- /dev/null
+++ b/pkgs/by-name/ta/tailscale/gui.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  xar,
+  cpio,
+  pbzx,
+  version,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tailscale-gui";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://pkgs.tailscale.com/stable/Tailscale-${finalAttrs.version}-macos.pkg";
+    hash = "sha256-MPS6OA6+0SN0IZjPPcV1fE6VS7BdzXZE+z5HkfoA31M=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    xar
+    cpio
+    pbzx
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    xar -xf $src
+    cd Distribution.pkg
+    pbzx -n Payload | cpio -i
+
+    mkdir -p $out/Applications/Tailscale.app
+    mkdir -p $out/bin
+
+    cp -R Contents $out/Applications/Tailscale.app/
+    ln -s "$out/Applications/Tailscale.app/Contents/MacOS/Tailscale" "$out/bin/tailscale"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Standalone Tailscale GUI client for macOS";
+    homepage = "https://tailscale.com";
+    changelog = "https://tailscale.com/changelog#client";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ anish ];
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 36b6e393f081..38d4a898f5dd 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -20,6 +20,9 @@
 
   nixosTests,
   tailscale-nginx-auth,
+
+  # for passthru.gui
+  callPackage,
 }:
 
 buildGoModule (finalAttrs: {
@@ -218,10 +221,13 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/tailscale completion zsh)
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) headscale;
-    inherit tailscale-nginx-auth;
-    tests = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
+  passthru = {
+    tests = {
+      inherit (nixosTests) headscale;
+      inherit tailscale-nginx-auth;
+      tests = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
+    };
+    gui = callPackage ./gui.nix { inherit (finalAttrs) version; };
   };
 
   meta = {
@@ -237,6 +243,7 @@ buildGoModule (finalAttrs: {
       philiptaron
       pyrox0
       ryan4yin
+      anish
     ];
   };
 })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d394294c8125..6b5626b62f32 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1700,6 +1700,7 @@ mapAliases {
   synth = throw "'synth' has been removed because it is unmaintained"; # Added 2025-11-15
   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
+  tailscale-gui = warnAlias "'tailscale-gui' has been renamed to/replaced by 'tailscale.gui'" tailscale.gui; # Added 2026-01-28
   tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
   taplo-cli = throw "'taplo-cli' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
   taplo-lsp = throw "'taplo-lsp' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
