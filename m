From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.indicio: init at 1.1.0
Date: Thu, 20 Aug 2026 11:33:52 +0000
Message-ID: <554670.patch.0ac99f2cb605@nixpkgs.nixlore.dev>
In-Reply-To: <554670@nixpkgs.nixlore.dev>
References: <554670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554670/commits/0ac99f2cb6051f6837d7c8640624349a5f5195fb
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/indicio/default.nix        | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/indicio/default.nix

diff --git a/pkgs/development/python-modules/indicio/default.nix b/pkgs/development/python-modules/indicio/default.nix
new file mode 100644
index 000000000000..f6679d398f1b
--- /dev/null
+++ b/pkgs/development/python-modules/indicio/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+
+  # build-system
+  uv-build,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "indicio";
+  version = "1.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "victorpoughon";
+    repo = "indicio";
+    tag = finalAttrs.version;
+    hash = "sha256-F2afc+Gi1EPxJYfvcIRdiCKpqTObxtU/ae6Y7qijw9Q=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.9,<0.11.0" "uv_build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  pythonImportsCheck = [
+    "indicio"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python interface to refractiveindex.info";
+    longDescription = ''
+      Indicio is a python package that provides offline access to the
+      refractiveindex.info database of optical constants.
+    '';
+    homepage = "https://codeberg.org/victorpoughon/indicio";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88035624401b..6a697552f067 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8286,6 +8286,8 @@ self: super: with self; {
 
   indexed-zstd = callPackage ../development/python-modules/indexed-zstd { inherit (pkgs) zstd; };
 
+  indicio = callPackage ../development/python-modules/indicio { };
+
   inequality = callPackage ../development/python-modules/inequality { };
 
   inference-gym = callPackage ../development/python-modules/inference-gym { };
