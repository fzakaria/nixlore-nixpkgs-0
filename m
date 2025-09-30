From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.kicost-digikey-api-v4: init at 0.1.3
Date: Tue, 30 Sep 2025 17:57:36 +0000
Message-ID: <447551.patch.0f169741c475@nixpkgs.nixlore.dev>
In-Reply-To: <447551@nixpkgs.nixlore.dev>
References: <447551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447551/commits/0f169741c4750f678f1f45f4e4c1e411294a97b0
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kicost-digikey-api-v4/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicost-digikey-api-v4/default.nix

diff --git a/pkgs/development/python-modules/kicost-digikey-api-v4/default.nix b/pkgs/development/python-modules/kicost-digikey-api-v4/default.nix
new file mode 100644
index 000000000000..91d7a33d4d85
--- /dev/null
+++ b/pkgs/development/python-modules/kicost-digikey-api-v4/default.nix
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
+  pname = "kicost-digikey-api-v4";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "set-soft";
+    repo = "kicost-digikey-api-v4";
+    tag = "v${version}";
+    hash = "sha256-0IpimgrxguI8Y7mwrHpG42bvbWPR/dukFRicbz3Olow=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "kicost_digikey_api_v4" ];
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
+    description = "KiCost plugin for the Digikey PartSearch API V4 ";
+    homepage = "https://github.com/set-soft/kicost-digikey-api-v4";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kiranshila ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 805ffc2c930a..64491a4ea5d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7761,6 +7761,8 @@ self: super: with self; {
 
   kicost-digikey-api-v3 = callPackage ../development/python-modules/kicost-digikey-api-v3 { };
 
+  kicost-digikey-api-v4 = callPackage ../development/python-modules/kicost-digikey-api-v4 { };
+
   kinparse = callPackage ../development/python-modules/kinparse { };
 
   kiss-headers = callPackage ../development/python-modules/kiss-headers { };
