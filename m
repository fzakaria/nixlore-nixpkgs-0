From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pysodium: init at 0.7.18
Date: Mon, 11 Aug 2025 15:53:08 +0000
Message-ID: <432855.patch.a5bebf0fb7ed@nixpkgs.nixlore.dev>
In-Reply-To: <432855@nixpkgs.nixlore.dev>
References: <432855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432855/commits/a5bebf0fb7ed36fbb16148c7f09f5cc9907289ef
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pysodium/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysodium/default.nix

diff --git a/pkgs/development/python-modules/pysodium/default.nix b/pkgs/development/python-modules/pysodium/default.nix
new file mode 100644
index 000000000000..6d0213e83481
--- /dev/null
+++ b/pkgs/development/python-modules/pysodium/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  libsodium,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pysodium";
+  version = "0.7.18";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "stef";
+    repo = "pysodium";
+    tag = "v${version}";
+    hash = "sha256-F2215AAI8UIvn6UbaJ/YxI4ZolCzlwY6nS5IafTs+i4=";
+  };
+
+  postPatch =
+    let
+      soext = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      substituteInPlace ./pysodium/__init__.py --replace-fail \
+        "ctypes.util.find_library('sodium') or ctypes.util.find_library('libsodium')" "'${libsodium}/lib/libsodium${soext}'"
+    '';
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ libsodium ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pysodium" ];
+
+  meta = {
+    description = "Wrapper for libsodium providing high level crypto primitives";
+    homepage = "https://github.com/stef/pysodium";
+    changelog = "https://github.com/stef/pysodium/releases/tag/v${version}";
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+    license = lib.licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42b200062644..ed904bfd451f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14066,6 +14066,8 @@ self: super: with self; {
 
   pysocks = callPackage ../development/python-modules/pysocks { };
 
+  pysodium = callPackage ../development/python-modules/pysodium { };
+
   pysol-cards = callPackage ../development/python-modules/pysol-cards { };
 
   pysolarmanv5 = callPackage ../development/python-modules/pysolarmanv5 { };
