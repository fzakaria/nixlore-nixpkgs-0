From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.proton-vpn-network-manager: remove
Date: Mon, 22 Dec 2025 19:28:26 +0000
Message-ID: <473395.patch.b1fd3a6c512f@nixpkgs.nixlore.dev>
In-Reply-To: <473395@nixpkgs.nixlore.dev>
References: <473395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473395/commits/b1fd3a6c512f6d687f113f6d0cbbda0658d072c7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code was moved to `proton-vpn-api-core` Python package upstream.
---
 pkgs/by-name/pr/protonvpn-gui/package.nix     |  1 -
 .../proton-vpn-network-manager/default.nix    | 89 -------------------
 pkgs/top-level/python-packages.nix            |  4 -
 3 files changed, 94 deletions(-)
 delete mode 100644 pkgs/development/python-modules/proton-vpn-network-manager/default.nix

diff --git a/pkgs/by-name/pr/protonvpn-gui/package.nix b/pkgs/by-name/pr/protonvpn-gui/package.nix
index f3133188f256..bc28c29302b9 100644
--- a/pkgs/by-name/pr/protonvpn-gui/package.nix
+++ b/pkgs/by-name/pr/protonvpn-gui/package.nix
@@ -49,7 +49,6 @@ python3Packages.buildPythonApplication rec {
     proton-keyring-linux
     proton-vpn-api-core
     proton-vpn-local-agent
-    proton-vpn-network-manager
     pycairo
     pygobject3
   ];
diff --git a/pkgs/development/python-modules/proton-vpn-network-manager/default.nix b/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
deleted file mode 100644
index 1a87e16f3265..000000000000
--- a/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  gobject-introspection,
-  apt,
-  iproute2,
-  setuptools,
-  networkmanager,
-  proton-core,
-  proton-vpn-api-core,
-  proton-vpn-local-agent,
-  pycairo,
-  pygobject3,
-  pyxdg,
-  pytest-asyncio,
-  pytestCheckHook,
-  pytest-cov-stub,
-}:
-
-buildPythonPackage rec {
-  pname = "proton-vpn-network-manager";
-  version = "0.13.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ProtonVPN";
-    repo = "python-proton-vpn-network-manager";
-    tag = "v${version}";
-    hash = "sha256-VMaj85oFxLkloR6hdeRHwVTBl44Mx5WEjOl9FnLf8+w=";
-  };
-
-  nativeBuildInputs = [
-    # Needed to recognize the NM namespace
-    gobject-introspection
-  ];
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    # Needed here for the NM namespace
-    networkmanager
-    proton-core
-    proton-vpn-api-core
-    proton-vpn-local-agent
-    pycairo
-    pygobject3
-    pyxdg
-  ];
-
-  postPatch = ''
-    substituteInPlace proton/vpn/backend/linux/networkmanager/killswitch/wireguard/killswitch_connection_handler.py \
-      --replace '/usr/sbin/ip' '${iproute2}/bin/ip'
-    substituteInPlace proton/vpn/backend/linux/networkmanager/killswitch/wireguard/wgkillswitch.py \
-      --replace '/usr/bin/apt' '${apt}/bin/apt'
-  '';
-
-  pythonImportsCheck = [
-    "proton.vpn.backend.linux.networkmanager"
-    "proton.vpn.backend.linux.networkmanager.killswitch.default"
-    "proton.vpn.backend.linux.networkmanager.killswitch.wireguard"
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-    pytest-asyncio
-  ];
-
-  # Needed for `pythonImportsCheck`, `preCheck` happens between `pythonImportsCheckPhase` and `pytestCheckPhase`.
-  preCheck = ''
-    # Needed for Permission denied: '/homeless-shelter'
-    export HOME=$(mktemp -d)
-    export XDG_RUNTIME_DIR=$(mktemp -d)
-  '';
-
-  meta = {
-    description = "Provides the necessary functionality for other ProtonVPN components to interact with NetworkManager";
-    homepage = "https://github.com/ProtonVPN/python-proton-vpn-network-manager";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      sebtm
-      rapiteanu
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3ce72065c29..9f073bd4d8cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12593,10 +12593,6 @@ self: super: with self; {
 
   proton-vpn-local-agent = callPackage ../development/python-modules/proton-vpn-local-agent { };
 
-  proton-vpn-network-manager =
-    callPackage ../development/python-modules/proton-vpn-network-manager
-      { };
-
   protonup-ng = callPackage ../development/python-modules/protonup-ng { };
 
   prov = callPackage ../development/python-modules/prov { };
