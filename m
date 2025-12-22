From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.proton-vpn-daemon: init at 0.13.4
Date: Mon, 22 Dec 2025 19:28:23 +0000
Message-ID: <473395.patch.a600641cdc6e@nixpkgs.nixlore.dev>
In-Reply-To: <473395@nixpkgs.nixlore.dev>
References: <473395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473395/commits/a600641cdc6e0eeb853185e38b8fff5b8f18049b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ProtonVPN/proton-vpn-daemon
---
 .../proton-vpn-daemon/default.nix             | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/proton-vpn-daemon/default.nix

diff --git a/pkgs/development/python-modules/proton-vpn-daemon/default.nix b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
new file mode 100644
index 000000000000..cf33b61f2bcc
--- /dev/null
+++ b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  bcc,
+  dbus-fast,
+  packaging,
+  proton-core,
+  proton-vpn-api-core,
+  psutil,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+  systemd-python,
+}:
+
+buildPythonPackage rec {
+  pname = "proton-vpn-daemon";
+  version = "0.13.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ProtonVPN";
+    repo = "proton-vpn-daemon";
+    tag = "v${version}";
+    hash = "sha256-0CqMGyaHjMktM3N1MfrELprZQZqJD1w/mFaOJvJApZQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    bcc
+    dbus-fast
+    packaging
+    proton-core
+    proton-vpn-api-core
+    psutil
+    systemd-python
+  ];
+
+  # Needed for `pythonImportsCheck`, `postBuild` happens between `pythonImportsCheckPhase` and `pytestCheckPhase`.
+  postBuild = ''
+    # Needed for Permission denied: '/homeless-shelter'
+    export HOME=$(mktemp -d)
+    export XDG_RUNTIME_DIR=$(mktemp -d)
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [
+    "proton.vpn.daemon"
+    "proton.vpn.daemon.split_tunneling"
+  ];
+
+  meta = {
+    description = "Daemons for Proton VPN Linux client";
+    homepage = "https://github.com/ProtonVPN/proton-vpn-daemon";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34075115837f..e3ce72065c29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12589,6 +12589,8 @@ self: super: with self; {
 
   proton-vpn-api-core = callPackage ../development/python-modules/proton-vpn-api-core { };
 
+  proton-vpn-daemon = callPackage ../development/python-modules/proton-vpn-daemon { };
+
   proton-vpn-local-agent = callPackage ../development/python-modules/proton-vpn-local-agent { };
 
   proton-vpn-network-manager =
