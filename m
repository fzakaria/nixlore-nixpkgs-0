From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.kicost-digikey-api-v3: init at 0.1.3
Date: Tue, 30 Sep 2025 17:57:35 +0000
Message-ID: <447551.patch.f134aa7f9844@nixpkgs.nixlore.dev>
In-Reply-To: <447551@nixpkgs.nixlore.dev>
References: <447551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447551/commits/f134aa7f9844405389a3d2ee0ac6be1d66e9000d
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kicost-digikey-api-v3/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicost-digikey-api-v3/default.nix

diff --git a/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix
new file mode 100644
index 000000000000..e7e4680dca6c
--- /dev/null
+++ b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  inflection,
+  setuptools,
+  requests,
+  urllib3,
+  six,
+  certifi,
+  pyopenssl,
+  tldextract,
+  python-dateutil,
+  distutils,
+}:
+buildPythonPackage rec {
+  pname = "kicost-digikey-api-v3";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "set-soft";
+    repo = "kicost-digikey-api-v3";
+    tag = "v${version}";
+    hash = "sha256-O4bYvf8EnAlcgJ/fqYEuo2+37Q6lTdmlSrmaD2Cl/q8=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "kicost_digikey_api_v3" ];
+
+  dependencies = [
+    inflection
+    requests
+    urllib3
+    six
+    certifi
+    pyopenssl
+    tldextract
+    python-dateutil
+    distutils
+  ];
+
+  meta = {
+    description = "KiCost plugin for the Digikey PartSearch API V3 ";
+    homepage = "https://github.com/set-soft/kicost-digikey-api-v3";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kiranshila ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57f028e1f2fe..805ffc2c930a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7759,6 +7759,8 @@ self: super: with self; {
 
   kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
 
+  kicost-digikey-api-v3 = callPackage ../development/python-modules/kicost-digikey-api-v3 { };
+
   kinparse = callPackage ../development/python-modules/kinparse { };
 
   kiss-headers = callPackage ../development/python-modules/kiss-headers { };
