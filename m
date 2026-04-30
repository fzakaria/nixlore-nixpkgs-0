From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wsl-vpnkit: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 21:51:34 +0000
Message-ID: <515199.patch.487672e8a6fa@nixpkgs.nixlore.dev>
In-Reply-To: <515199@nixpkgs.nixlore.dev>
References: <515199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515199/commits/487672e8a6fa35cefa537d2ade2bc3ffacbe773b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram with PATH covers the runtime input list. The fix.aliases
directive has no runtime equivalent (aliases would only have mattered
if resholve were rewriting bare command names) and fix.ping is
redundant with iputils on PATH. execer directives are informational
only and dropped.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 pkgs/by-name/ws/wsl-vpnkit/package.nix | 60 +++++++++++---------------
 1 file changed, 26 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ws/wsl-vpnkit/package.nix b/pkgs/by-name/ws/wsl-vpnkit/package.nix
index 5d3619ef82a0..56daca3b8a13 100644
--- a/pkgs/by-name/ws/wsl-vpnkit/package.nix
+++ b/pkgs/by-name/ws/wsl-vpnkit/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  resholve,
   fetchFromGitHub,
+  makeWrapper,
+  stdenvNoCC,
 
   # Runtime dependencies
   coreutils,
@@ -23,7 +24,7 @@ let
     '';
   });
 in
-resholve.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "wsl-vpnkit";
   inherit version;
 
@@ -34,46 +35,37 @@ resholve.mkDerivation {
     hash = "sha256-Igbr3L2W32s4uBepllSz07bkbI3qwAKMZkBrXLqGrGA=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   postPatch = ''
     substituteInPlace wsl-vpnkit \
-      --replace "/app/wsl-vm" "${gvproxy}/bin/gvforwarder" \
-      --replace "/app/wsl-gvproxy.exe" "${gvproxyWin}/bin/gvproxy-windows.exe"
+      --replace-fail "/app/wsl-vm" "${gvproxy}/bin/gvforwarder" \
+      --replace-fail "/app/wsl-gvproxy.exe" "${gvproxyWin}/bin/gvproxy-windows.exe"
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp wsl-vpnkit $out/bin
-  '';
-
-  solutions.wsl-vpnkit = {
-    scripts = [ "bin/wsl-vpnkit" ];
-    interpreter = "none";
-    inputs = [
-      coreutils
-      dnsutils
-      gawk
-      gnugrep
-      iproute2
-      iptables
-      iputils
-      wget
-    ];
+    runHook preInstall
 
-    keep = {
-      "$VMEXEC_PATH" = true;
-      "$GVPROXY_PATH" = true;
-    };
+    install -Dm 0755 wsl-vpnkit $out/bin/wsl-vpnkit
 
-    execer = [
-      "cannot:${iproute2}/bin/ip"
-      "cannot:${wget}/bin/wget"
-    ];
+    runHook postInstall
+  '';
 
-    fix = {
-      aliases = true;
-      ping = "${iputils}/bin/ping";
-    };
-  };
+  postFixup = ''
+    wrapProgram $out/bin/wsl-vpnkit \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          dnsutils
+          gawk
+          gnugrep
+          iproute2
+          iptables
+          iputils
+          wget
+        ]
+      }
+  '';
 
   meta = {
     description = "Provides network connectivity to Windows Subsystem for Linux (WSL) when blocked by VPN";
