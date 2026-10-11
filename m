From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bitvis-protobuf: init at 2.0.4
Date: Sun, 11 Oct 2026 22:37:16 +0000
Message-ID: <572994.patch.c74ab76e3e21@nixpkgs.nixlore.dev>
In-Reply-To: <572994@nixpkgs.nixlore.dev>
References: <572994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572994/commits/c74ab76e3e211db39bfae5698d2535fce0f5326e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bitvis-protobuf/default.nix               | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/bitvis-protobuf/default.nix

diff --git a/pkgs/development/python-modules/bitvis-protobuf/default.nix b/pkgs/development/python-modules/bitvis-protobuf/default.nix
new file mode 100644
index 000000000000..e1ee6b55e9d3
--- /dev/null
+++ b/pkgs/development/python-modules/bitvis-protobuf/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  grpcio-tools,
+  setuptools,
+  wheel,
+  getmac,
+  protobuf,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bitvis-protobuf";
+  version = "2.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bitvis-io";
+    repo = "bitvis-protobuf";
+    tag = finalAttrs.version;
+    hash = "sha256-WLbWm37VsyTJ2wba8K5dGnILsmp31Kd7OFgK0ScwhRA=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "grpcio-tools>=1.64.0,<=1.80.0" "grpcio-tools>=1.64.0"
+  '';
+
+  build-system = [
+    grpcio-tools
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    getmac
+    protobuf
+  ];
+
+  doCheck = false; # Upstream has no tests.
+
+  pythonImportsCheck = [
+    "bitvis_protobuf"
+    "bitvis_protobuf.cli"
+  ];
+
+  meta = {
+    description = "Protobuf definitions for Bitvis Power Hub";
+    homepage = "https://github.com/bitvis-io/bitvis-protobuf";
+    changelog = "https://github.com/bitvis-io/bitvis-protobuf/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "bitvis-listen";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..80f0b3b7717e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2491,6 +2491,8 @@ self: super: with self; {
 
   bitvector-for-humans = callPackage ../development/python-modules/bitvector-for-humans { };
 
+  bitvis-protobuf = callPackage ../development/python-modules/bitvis-protobuf { };
+
   bizkaibus = callPackage ../development/python-modules/bizkaibus { };
 
   bk7231tools = callPackage ../development/python-modules/bk7231tools { };
