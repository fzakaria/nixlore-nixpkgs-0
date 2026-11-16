From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.roundtrip: init at 0.1.1
Date: Mon, 16 Nov 2026 18:01:27 +0000
Message-ID: <589111.patch.fda9ce5acd63@nixpkgs.nixlore.dev>
In-Reply-To: <589111@nixpkgs.nixlore.dev>
References: <589111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589111/commits/fda9ce5acd63e2dae8b160b426a296d1b55ae473
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Round trip translation for NLP data augmentation

https://pypi.org/project/roundtrip
---
 .../python-modules/roundtrip/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/roundtrip/default.nix

diff --git a/pkgs/development/python-modules/roundtrip/default.nix b/pkgs/development/python-modules/roundtrip/default.nix
new file mode 100644
index 000000000000..0dc21f6a7938
--- /dev/null
+++ b/pkgs/development/python-modules/roundtrip/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  google-cloud-translate,
+  mtranslate,
+  nix-update-script,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "roundtrip";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-HRIkp0MIHg5PCBJZeco5y5POoGjLyonkm7QTan98+4A=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    google-cloud-translate
+    mtranslate
+  ];
+
+  pythonImportsCheck = [ "roundtrip" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Round trip translation for NLP data augmentation";
+    homepage = "https://pypi.org/project/roundtrip";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5056faacf8ff..76a1270cf923 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18637,6 +18637,8 @@ self: super: with self; {
 
   rouge-score = callPackage ../development/python-modules/rouge-score { };
 
+  roundtrip = callPackage ../development/python-modules/roundtrip { };
+
   routeros-api = callPackage ../development/python-modules/routeros-api { };
 
   routes = callPackage ../development/python-modules/routes { };
