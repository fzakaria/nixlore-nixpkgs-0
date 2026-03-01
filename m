From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-code-minimap: init at 0.1.1
Date: Sun, 01 Mar 2026 17:23:12 +0000
Message-ID: <495559.patch.edaa90a74f7a@nixpkgs.nixlore.dev>
In-Reply-To: <495559@nixpkgs.nixlore.dev>
References: <495559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495559/commits/edaa90a74f7a1167d3b2669e6411c72f32df1d79
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-code-minimap/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-code-minimap/default.nix

diff --git a/pkgs/development/python-modules/python-code-minimap/default.nix b/pkgs/development/python-modules/python-code-minimap/default.nix
new file mode 100644
index 000000000000..1c80b7cd5bd3
--- /dev/null
+++ b/pkgs/development/python-modules/python-code-minimap/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-code-minimap";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "joouha";
+    repo = "python-code-minimap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zp0F5vJPZAp8lBFBOLWYMuAzlerXDa0vM9P3oBtBjGo=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "uv_build>=0.9.0,<0.10.0" \
+        "uv_build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  pythonImportsCheck = [ "code_minimap" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Pure Python code minimap render";
+    homepage = "https://github.com/joouha/python-code-minimap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 255cbae68748..737af2df9b4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15423,6 +15423,8 @@ self: super: with self; {
 
   python-clementine-remote = callPackage ../development/python-modules/python-clementine-remote { };
 
+  python-code-minimap = callPackage ../development/python-modules/python-code-minimap { };
+
   python-codon-tables = callPackage ../development/python-modules/python-codon-tables { };
 
   python-coinmarketcap = callPackage ../development/python-modules/python-coinmarketcap { };
