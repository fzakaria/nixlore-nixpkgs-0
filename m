From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.proton-vpn-daemon: 0.13.6 -> 0.14.1
Date: Tue, 11 Aug 2026 15:29:14 +0000
Message-ID: <551532.patch.0af4e38cc5fd@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532/commits/0af4e38cc5fd4ca2f0c7e32694a9718e30816439
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 .../proton-vpn-daemon/default.nix             | 37 ++++++++++++++++---
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-daemon/default.nix b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
index eeee850659eb..8dde0a282766 100644
--- a/pkgs/development/python-modules/proton-vpn-daemon/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  coreutils,
   bcc,
   dbus-fast,
   packaging,
@@ -15,16 +16,16 @@
   systemd-python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "proton-vpn-daemon";
-  version = "0.13.6";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-daemon";
-    tag = "v${version}";
-    hash = "sha256-HlRxTBLiuboKvMTL3NgX7i/fMBvJqIB4O12tJX1Lv9U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bgZgBilVRMiPPnh2EZSt8j6Jtjz2M5VdtFQVM4+5yf0=";
   };
 
   build-system = [
@@ -41,6 +42,32 @@ buildPythonPackage rec {
     systemd-python
   ];
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        'entry_points={' \
+        'entry_points={"console_scripts": ["proton-vpn-daemon = proton.vpn.daemon.__main__:run_forever"],'
+  '';
+
+  postInstall = ''
+    install -Dm644 rpmbuild/SOURCES/dbus.conf \
+      $out/share/dbus-1/system.d/me.proton.vpn.split_tunneling.conf
+    mkdir -p $out/share/dbus-1/system-services $out/lib/systemd/system
+    substitute rpmbuild/SOURCES/dbus.service \
+      $out/share/dbus-1/system-services/me.proton.vpn.split_tunneling.service \
+      --replace-fail \
+        /bin/false \
+        ${coreutils}/bin/false \
+      --replace-fail \
+        SystemdService=proton.VPN.service \
+        SystemdService=me.proton.vpn.split_tunneling.service
+    substitute rpmbuild/SOURCES/systemd.service \
+      $out/lib/systemd/system/me.proton.vpn.split_tunneling.service \
+      --replace-fail \
+        '/usr/bin/python3 -m proton.vpn.daemon' \
+        "$out/bin/proton-vpn-daemon"
+  '';
+
   # Needed for `pythonImportsCheck`, `postBuild` happens between `pythonImportsCheckPhase` and `pytestCheckPhase`.
   postBuild = ''
     # Needed for Permission denied: '/homeless-shelter'
@@ -66,4 +93,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ anthonyroussel ];
   };
-}
+})
