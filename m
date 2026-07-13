From: "Burfeind, Jan-Niklas" <jan-niklas.burfeind@sennheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-codegen: init at 1.0
Date: Mon, 13 Jul 2026 09:53:10 +0000
Message-ID: <541373.patch.85f31bf6ccb6@nixpkgs.nixlore.dev>
In-Reply-To: <541373@nixpkgs.nixlore.dev>
References: <541373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541373/commits/85f31bf6ccb61051b8b58e62105e03509656f65e
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-codegen/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-codegen/default.nix

diff --git a/pkgs/development/python-modules/python-codegen/default.nix b/pkgs/development/python-modules/python-codegen/default.nix
new file mode 100644
index 000000000000..5fd5fe36a975
--- /dev/null
+++ b/pkgs/development/python-modules/python-codegen/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-codegen";
+  version = "1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andreif";
+    repo = "codegen";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-SCYXTQzDVgVIfskKGEHhW73uT0M8E0KDLVj/RQ5XKOc=";
+  };
+
+  build-system = [ setuptools ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "License :: OSI Approved :: BSD" ""
+  '';
+
+  pythonImportsCheck = [ "codegen" ];
+
+  meta = {
+    description = "Extension to ast that allows ast -> python code generation";
+    homepage = "https://github.com/andreif/codegen";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ aiyion ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d018f898339d..92ce4b6812b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16367,6 +16367,8 @@ self: super: with self; {
 
   python-code-minimap = callPackage ../development/python-modules/python-code-minimap { };
 
+  python-codegen = callPackage ../development/python-modules/python-codegen { };
+
   python-codon-tables = callPackage ../development/python-modules/python-codon-tables { };
 
   python-coinmarketcap = callPackage ../development/python-modules/python-coinmarketcap { };
