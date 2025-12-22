From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.proton-vpn-api-core: 0.13.2 -> 0.14.1
Date: Mon, 22 Dec 2025 19:28:27 +0000
Message-ID: <473395.patch.c0bede6ca6ad@nixpkgs.nixlore.dev>
In-Reply-To: <473395@nixpkgs.nixlore.dev>
References: <473395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473395/commits/c0bede6ca6ad54b54925a18082b6d808a76cab37
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ProtonVPN/python-proton-vpn-api-core/compare/v4.13.2...v4.14.1
---
 .../proton-vpn-api-core/default.nix           | 54 ++++++++++++++-----
 1 file changed, 42 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index d0581567acf0..0f2ad12ae28b 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -2,35 +2,56 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  aiohttp,
   cryptography,
+  distro,
   fido2,
-  setuptools,
+  gobject-introspection,
+  iproute2,
   jinja2,
+  networkmanager,
   proton-core,
+  proton-vpn-local-agent,
+  pycairo,
+  pygobject3,
   pynacl,
-  aiohttp,
   pyopenssl,
   pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pyxdg,
   requests,
   sentry-sdk,
-  pyxdg,
-  distro,
-  pytestCheckHook,
-  pytest-cov-stub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "proton-vpn-api-core";
-  version = "4.13.2";
+  version = "4.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
     rev = "v${version}";
-    hash = "sha256-oFTlN/mi4TACmqbebKirYdqDEYzUejK4SKbKgFWONDo=";
+    hash = "sha256-xyCjzcSasLGm2DMMViI1wpzcLd0mmaBvIyI1HrtW+Gg=";
   };
 
+  postPatch = ''
+    substituteInPlace proton/vpn/backend/networkmanager/killswitch/wireguard/killswitch_connection_handler.py \
+      --replace-fail '["/usr/sbin/ip", "route"]' '["${iproute2}/bin/ip", "route"]'
+  '';
+
+  nativeBuildInputs = [
+    # Needed to recognize the NM namespace
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = [
+    # Needed here for the NM namespace
+    networkmanager
+  ];
+
   build-system = [
     setuptools
   ];
@@ -40,18 +61,27 @@ buildPythonPackage rec {
     distro
     fido2
     jinja2
-    pynacl
     proton-core
-    sentry-sdk
+    proton-vpn-local-agent
+    pycairo
+    pygobject3
+    pynacl
     pyxdg
+    sentry-sdk
   ];
 
   pythonImportsCheck = [
-    "proton.vpn.core"
+    "proton.vpn.backend.networkmanager.core"
+    "proton.vpn.backend.networkmanager.killswitch.default"
+    "proton.vpn.backend.networkmanager.killswitch.wireguard"
+    "proton.vpn.backend.networkmanager.protocol.openvpn"
+    "proton.vpn.backend.networkmanager.protocol.wireguard"
     "proton.vpn.connection"
+    "proton.vpn.core"
     "proton.vpn.killswitch.interface"
     "proton.vpn.logging"
     "proton.vpn.session"
+    "proton.vpn.split_tunneling"
   ];
 
   nativeCheckInputs = [
@@ -63,7 +93,7 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
-  # Needed for `pythonImportsCheck`, `preCheck` happens between `pythonImportsCheckPhase` and `pytestCheckPhase`.
+  # Needed for `pythonImportsCheck`, `postInstall` happens between `pythonImportsCheckPhase` and `pytestCheckPhase`.
   postInstall = ''
     # Needed for Permission denied: '/homeless-shelter'
     export HOME=$(mktemp -d)
