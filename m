From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alphaessopenapi: init at 0.0.17
Date: Sat, 03 Jan 2026 14:59:38 +0000
Message-ID: <476619.patch.18f3e8008fed@nixpkgs.nixlore.dev>
In-Reply-To: <476619@nixpkgs.nixlore.dev>
References: <476619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476619/commits/18f3e8008fed233266031a7cb291f5b5273303f9
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../alphaessopenapi/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/alphaessopenapi/default.nix

diff --git a/pkgs/development/python-modules/alphaessopenapi/default.nix b/pkgs/development/python-modules/alphaessopenapi/default.nix
new file mode 100644
index 000000000000..f0a28f9c2fce
--- /dev/null
+++ b/pkgs/development/python-modules/alphaessopenapi/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  aiohttp,
+  voluptuous,
+}:
+buildPythonPackage rec {
+  pname = "alphaess";
+  version = "0.0.17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CharlesGillanders";
+    repo = "alphaess-openAPI";
+    tag = version;
+    sha256 = "sha256-ECOL1fCJDL9OEDKElw9yAzF5SF3RB/6TrgK26ddtSzw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    voluptuous
+  ];
+
+  pythonImportsCheck = [
+    "alphaess"
+  ];
+
+  meta = {
+    homepage = "https://github.com/CharlesGillanders/alphaess-openAPI";
+    description = "Library that uses the Alpha ESS Open API to retrieve data on your Alpha ESS inverter, photovoltaic panels, and battery";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ benediktbroich ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6bb7a027f12..c48f4947147f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -690,6 +690,8 @@ self: super: with self; {
 
   alpha-vantage = callPackage ../development/python-modules/alpha-vantage { };
 
+  alphaessopenapi = callPackage ../development/python-modules/alphaessopenapi { };
+
   altair = callPackage ../development/python-modules/altair { };
 
   altcha = callPackage ../development/python-modules/altcha { };
