From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.kicost-digikey-api-v3: init at 0.1.3
Date: Sun, 08 Mar 2026 15:00:03 +0000
Message-ID: <497926.patch.8df20a66a871@nixpkgs.nixlore.dev>
In-Reply-To: <497926@nixpkgs.nixlore.dev>
References: <497926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497926/commits/8df20a66a8711ed11c45203e10538367e223cb9f
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kicost-digikey-api-v3/default.nix         | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicost-digikey-api-v3/default.nix

diff --git a/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix
new file mode 100644
index 000000000000..c9d64c5e7ad8
--- /dev/null
+++ b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix
@@ -0,0 +1,57 @@
+{
+  buildPythonPackage,
+  certifi,
+  distutils,
+  fetchFromGitHub,
+  inflection,
+  lib,
+  pyopenssl,
+  python-dateutil,
+  setuptools,
+  six,
+  tldextract,
+  requests,
+  urllib3,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kicost-digikey-api-v3";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "set-soft";
+    repo = "kicost-digikey-api-v3";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-O4bYvf8EnAlcgJ/fqYEuo2+37Q6lTdmlSrmaD2Cl/q8=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  # Dependencies as specified in setup.py
+  dependencies = [
+    certifi
+    distutils
+    inflection
+    pyopenssl
+    python-dateutil
+    requests
+    six
+    tldextract
+    urllib3
+  ];
+
+  doCheck = true;
+  pythonImportsCheck = [ "kicost_digikey_api_v3" ];
+
+  meta = {
+    description = "KiCost plugin for the Digikey PartSearch API v3";
+    homepage = "https://github.com/set-soft/kicost-digikey-api-v3";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93360c36724f..4d59c0fab0fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8395,6 +8395,8 @@ self: super: with self; {
 
   kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
 
+  kicost-digikey-api-v3 = callPackage ../development/python-modules/kicost-digikey-api-v3 { };
+
   kinparse = callPackage ../development/python-modules/kinparse { };
 
   kiosker-python-api = callPackage ../development/python-modules/kiosker-python-api { };
