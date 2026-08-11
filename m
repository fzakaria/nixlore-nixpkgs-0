From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.proton-vpn-api-core: 5.2.5 -> 6.1.1
Date: Tue, 11 Aug 2026 15:29:13 +0000
Message-ID: <551532.patch.a9e503de5d28@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532/commits/a9e503de5d28cba4210802d5093441af31d446ab
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the Rust extension and services using the public sparse registry.
Use the public protun 2.2.1 release for the submodule missing from the
GitHub mirror, and restore the Python extension tests.

Assisted-by: Codex (GPT-6)
---
 .../proton-vpn-api-core/default.nix           | 98 ++++++++++++++++---
 1 file changed, 87 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index bc286d401c03..94e7a9bf3314 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -3,14 +3,18 @@
   buildPythonPackage,
   fetchFromGitHub,
   aiohttp,
+  cargo,
   cryptography,
+  dbus-fast,
   distro,
   fido2,
   gobject-introspection,
-  iproute2,
   jinja2,
+  libmnl,
+  libnftnl,
   networkmanager,
   packaging,
+  pkg-config,
   proton-core,
   proton-vpn-local-agent,
   pycairo,
@@ -21,33 +25,72 @@
   pytest-cov-stub,
   pytestCheckHook,
   pyxdg,
+  python,
   requests,
+  rustc,
+  rustPlatform,
   sentry-sdk,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "proton-vpn-api-core";
-  version = "5.2.5";
+  version = "6.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
-    rev = "v${version}";
-    hash = "sha256-OGbms0FP0UjHjqvzlFpJIZo3bPFirVcwtVgvAvA9QZA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qM2S9tOh5NvrJJ9Unkr1DiLpNXPAN03OhIcxtO9rka0=";
   };
 
-  postPatch = ''
-    substituteInPlace proton/vpn/backend/networkmanager/killswitch/wireguard/killswitch_connection_handler.py \
-      --replace-fail '["/usr/sbin/ip", "route"]' '["${iproute2}/bin/ip", "route"]'
-  '';
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-5+bL1x9nSKyrpsGlHZ5PelpXbrNFvU04zY+g5FWZdc4=";
+  };
+
+  # https://github.com/ProtonVPN/python-proton-vpn-api-core/issues/44
+  # The submodule revision is not available in the public mirror; use the
+  # public release matching the version recorded in Cargo.lock.
+  postUnpack =
+    let
+      protunSrc = fetchFromGitHub {
+        owner = "ProtonVPN";
+        repo = "protun";
+        tag = "v2.2.1";
+        hash = "sha256-y7FHI72aA8gpe8VLrTgwAMI5pmIIdYcOMyqGzqQr36U=";
+      };
+    in
+    ''
+      cp -r ${protunSrc}/. "$sourceRoot/dependencies/protun/"
+      chmod -R u+w "$sourceRoot/dependencies/protun"
+    '';
 
   nativeBuildInputs = [
+    cargo
     # Needed to recognize the NM namespace
     gobject-introspection
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
   ];
 
+  buildInputs = [
+    libmnl
+    libnftnl
+  ];
+
+  env.PYO3_PYTHON = "${python.interpreter}";
+
+  # Upstream's setup.py expects proton/vpn/platform.abi3.so to exist before
+  # building the wheel. Cargo builds that extension and the two service
+  # binaries installed in postInstall.
+  preBuild = ''
+    cargo build --release --offline --locked -j "$NIX_BUILD_CORES"
+    cp target/release/libproton_vpn_platform.so proton/vpn/platform.abi3.so
+  '';
+
   propagatedBuildInputs = [
     # Needed here for the NM namespace
     networkmanager
@@ -59,6 +102,7 @@ buildPythonPackage rec {
 
   dependencies = [
     cryptography
+    dbus-fast
     distro
     fido2
     jinja2
@@ -79,6 +123,8 @@ buildPythonPackage rec {
     "proton.vpn.backend.networkmanager.protocol.openvpn"
     "proton.vpn.backend.networkmanager.protocol.wireguard"
     "proton.vpn.connection"
+    "proton.vpn.platform"
+    "proton.vpn.backend.firewall_kill_switch"
     "proton.vpn.core"
     "proton.vpn.killswitch.interface"
     "proton.vpn.logging"
@@ -95,13 +141,39 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
-  # Needed for `pythonImportsCheck`, `postInstall` happens between `pythonImportsCheckPhase` and `pytestCheckPhase`.
   postInstall = ''
+    mkdir -p $out/lib/NetworkManager/VPN $out/share/dbus-1/system-services $out/lib/systemd/system
+    install -Dm755 target/release/nm-protun-service -t $out/libexec
+    install -Dm755 target/release/proton-vpn-kill-switch-service -t $out/libexec
+    install -Dm644 resources/nm-protun-service.conf \
+      $out/share/dbus-1/system.d/nm-protun-service.conf
+    install -Dm644 resources/proton-vpn-kill-switch.conf \
+      $out/share/dbus-1/system.d/me.proton.vpn.kill_switch.conf
+    substitute resources/nm-protun.name $out/lib/NetworkManager/VPN/nm-protun.name \
+      --replace-fail \
+        'program=$PWD/target/debug/nm-protun-service' \
+        "program=$out/libexec/nm-protun-service"
+    substitute resources/proton-vpn-kill-switch.dbus-service \
+      $out/share/dbus-1/system-services/me.proton.vpn.kill_switch.service \
+      --replace-fail \
+        /usr/libexec/proton-vpn-kill-switch-service \
+        "$out/libexec/proton-vpn-kill-switch-service"
+    substitute resources/proton-vpn-kill-switch-boot.service \
+      $out/lib/systemd/system/proton-vpn-kill-switch-boot.service \
+      --replace-fail \
+        /usr/libexec/proton-vpn-kill-switch-service \
+        "$out/libexec/proton-vpn-kill-switch-service"
+
     # Needed for Permission denied: '/homeless-shelter'
     export HOME=$(mktemp -d)
     export XDG_RUNTIME_DIR=$(mktemp -d)
   '';
 
+  # The timezone path tests use the conventional system zoneinfo directory.
+  preCheck = ''
+    export PYTHONTZPATH=/usr/share/zoneinfo
+  '';
+
   disabledTests = [
     # Permission denied: '/run'
     "test_ensure_configuration_file_is_created"
@@ -114,6 +186,10 @@ buildPythonPackage rec {
     "test_ensure_configuration_file_is_deleted"
   ];
 
+  # Register through networking.networkmanager.plugins so both NetworkManager
+  # and libnm can discover Protun, and its D-Bus policies are installed.
+  passthru.networkManagerPlugin = "VPN/nm-protun.name";
+
   meta = {
     description = "Acts as a facade to the other Proton VPN components, exposing a uniform API to the available Proton VPN services";
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-api-core";
@@ -124,4 +200,4 @@ buildPythonPackage rec {
       rapiteanu
     ];
   };
-}
+})
