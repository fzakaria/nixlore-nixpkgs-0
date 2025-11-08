From: "Ethan Thoma" <ethanthoma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.streamingjson: init at 0.0.5
Date: Sat, 08 Nov 2025 09:12:30 +0000
Message-ID: <459699.patch.efabfaf55b30@nixpkgs.nixlore.dev>
In-Reply-To: <459699@nixpkgs.nixlore.dev>
References: <459699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459699/commits/efabfaf55b309b2d4b0580550950a9534e62bbed
X-GitHub-Login: ethanthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/streamingjson/default.nix  | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamingjson/default.nix

diff --git a/pkgs/development/python-modules/streamingjson/default.nix b/pkgs/development/python-modules/streamingjson/default.nix
new file mode 100644
index 000000000000..38a6a8b0a38d
--- /dev/null
+++ b/pkgs/development/python-modules/streamingjson/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  __structuredAttrs = true;
+
+  pname = "streamingjson";
+  version = "0.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "karminski";
+    repo = "streaming-json-py";
+    tag = version;
+    hash = "sha256-XKqW5gbK55OKoAWftoh5CmGc0Sn5FOvGKmrAbsEvIMo=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "streamingjson" ];
+
+  meta = {
+    description = "Streamlined, user-friendly JSON streaming preprocessor";
+    homepage = "https://github.com/karminski/streaming-json-py";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethanthoma ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f55fca156bd..40bd6a15967c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19966,6 +19966,8 @@ self: super: with self; {
 
   streaming-form-data = callPackage ../development/python-modules/streaming-form-data { };
 
+  streamingjson = callPackage ../development/python-modules/streamingjson { };
+
   streamlabswater = callPackage ../development/python-modules/streamlabswater { };
 
   streamlit = callPackage ../development/python-modules/streamlit { };
