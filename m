From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.mintotp: init at 0.3.0
Date: Fri, 14 Aug 2026 19:10:06 +0000
Message-ID: <552737.patch.df88375402f9@nixpkgs.nixlore.dev>
In-Reply-To: <552737@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737/commits/df88375402f95afa4d828aea16e07eb04b62bfe6
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed as a test dependency of python3Packages.trailbase.

Assisted-by: Grok 4.6 (xAI)
---
 .../python-modules/mintotp/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/mintotp/default.nix

diff --git a/pkgs/development/python-modules/mintotp/default.nix b/pkgs/development/python-modules/mintotp/default.nix
new file mode 100644
index 000000000000..188baf5732e4
--- /dev/null
+++ b/pkgs/development/python-modules/mintotp/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mintotp";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-0PTbXts4p0gRIBdqUm6MKVObnoBYHdLcwYEVV9d8+tU=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "mintotp" ];
+
+  meta = {
+    description = "Minimal TOTP generator";
+    homepage = "https://github.com/susam/mintotp";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.lucasew ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed8bc8d44391..52fd6db199fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10592,6 +10592,8 @@ self: super: with self; {
 
   miniupnpc = callPackage ../development/python-modules/miniupnpc { };
 
+  mintotp = callPackage ../development/python-modules/mintotp { };
+
   mip = callPackage ../development/python-modules/mip { };
 
   mir-eval = callPackage ../development/python-modules/mir-eval { };
