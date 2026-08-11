From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pycrate: init at 0.8.1
Date: Tue, 11 Aug 2026 19:05:22 +0000
Message-ID: <551581.patch.2a977b6470bb@nixpkgs.nixlore.dev>
In-Reply-To: <551581@nixpkgs.nixlore.dev>
References: <551581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551581/commits/2a977b6470bbbf5c9edfab287bd4529b649c5fd5
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycrate/default.nix        | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycrate/default.nix

diff --git a/pkgs/development/python-modules/pycrate/default.nix b/pkgs/development/python-modules/pycrate/default.nix
new file mode 100644
index 000000000000..d929ea9a7d66
--- /dev/null
+++ b/pkgs/development/python-modules/pycrate/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptomobile,
+  pysctp,
+  lxml,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pycrate";
+  version = "0.8.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pycrate-org";
+    repo = "pycrate";
+    tag = finalAttrs.version;
+    hash = "sha256-FUVEkzfDIbPw4e2ADMCnqycZjg9m1fvyLIU9xHwO6jA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptomobile # for NASLTE / NAS5G / corenet
+    pysctp # for corenet
+    lxml # for diameter_dict
+  ];
+
+  pythonImportsCheck = [
+    "pycrate_core"
+    "pycrate_ether"
+    "pycrate_media"
+    "pycrate_asn1c"
+    "pycrate_asn1dir"
+    "pycrate_asn1rt"
+    "pycrate_csn1"
+    "pycrate_csn1dir"
+    "pycrate_mobile"
+    "pycrate_diameter"
+    "pycrate_corenet"
+    "pycrate_sys"
+    "pycrate_crypto"
+    "pycrate_osmo"
+    "pycrate_gmr1"
+    "pycrate_gmr1_csn1"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    cd test # working directory must be correct, so that resources can be accessed using relatives paths
+    find . -name '*.py' -exec ${python.interpreter} {} \;
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Software suite to handle various data and protocol formats";
+    homepage = "https://github.com/pycrate-org/pycrate";
+    changelog = "https://github.com/pycrate-org/pycrate/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3856949d48ba..861f2effa802 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14381,6 +14381,8 @@ self: super: with self; {
 
   pycrashreport = callPackage ../development/python-modules/pycrashreport { };
 
+  pycrate = callPackage ../development/python-modules/pycrate { };
+
   pycrdt = callPackage ../development/python-modules/pycrdt { };
 
   pycrdt-store = callPackage ../development/python-modules/pycrdt-store { };
