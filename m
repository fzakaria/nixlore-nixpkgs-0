From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nrf802154-sniffer: init at 0.8.0
Date: Fri, 30 Oct 2026 08:12:20 +0000
Message-ID: <580824.patch.7bcac5b8d7c0@nixpkgs.nixlore.dev>
In-Reply-To: <580824@nixpkgs.nixlore.dev>
References: <580824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580824/commits/7bcac5b8d7c061599b9ab78cff43491202421e9c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to enable NRF-based 802.15.4 sniffer

https://github.com/nordicsemi/nRF-Sniffer-for-802.15.4
---
 .../nrf802154-sniffer/default.nix             | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/nrf802154-sniffer/default.nix

diff --git a/pkgs/development/python-modules/nrf802154-sniffer/default.nix b/pkgs/development/python-modules/nrf802154-sniffer/default.nix
new file mode 100644
index 000000000000..64c6996cce97
--- /dev/null
+++ b/pkgs/development/python-modules/nrf802154-sniffer/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pyserial,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nrf802154-sniffer";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nordicsemi";
+    repo = "nRF-Sniffer-for-802.15.4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xzulfhbxQIreyo5rMtaapFTv/A0FWVXb+x1sjTO5lpo=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "name=DISTRIBUTION_NAME," "name=DISTRIBUTION_NAME, version='${finalAttrs.version}',"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyserial ];
+
+  pythonImportsCheck = [ "nrf802154_sniffer" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Module to enable NRF-based 802.15.4 sniffer";
+    homepage = "https://github.com/nordicsemi/nRF-Sniffer-for-802.15.4";
+    changelog = "https://github.com/nordicsemi/nRF-Sniffer-for-802.15.4/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dccbfc02f446..f8c48fdce8be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12340,6 +12340,8 @@ self: super: with self; {
 
   nrf-ota = callPackage ../development/python-modules/nrf-ota { };
 
+  nrf802154-sniffer = callPackage ../development/python-modules/nrf802154-sniffer { };
+
   nrgkick-api = callPackage ../development/python-modules/nrgkick-api { };
 
   nsapi = callPackage ../development/python-modules/nsapi { };
