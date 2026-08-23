From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.htpy: init at 26.5.1
Date: Sun, 23 Aug 2026 06:20:46 +0000
Message-ID: <555638.patch.6e8833bdb582@nixpkgs.nixlore.dev>
In-Reply-To: <555638@nixpkgs.nixlore.dev>
References: <555638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555638/commits/6e8833bdb5825b7321c3620f6438b61a91c55b20
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/htpy/default.nix           | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/htpy/default.nix

diff --git a/pkgs/development/python-modules/htpy/default.nix b/pkgs/development/python-modules/htpy/default.nix
new file mode 100644
index 000000000000..9c7fb63bfe0c
--- /dev/null
+++ b/pkgs/development/python-modules/htpy/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+  # dependencies
+  markupsafe,
+  typing-extensions,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "htpy";
+  version = "26.5.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Q6NlwfxnAJTaeBuSOIMBkznOwDE5fWHV/l+OLyJ4tj4=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    markupsafe
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "htpy" ];
+
+  meta = {
+    description = "Library that makes writing HTML in plain Python fun and efficient, without a template language";
+    homepage = "https://htpy.dev/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stefanboca ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2d398202ea5..b5a2efc0883b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7935,6 +7935,8 @@ self: super: with self; {
 
   htmltools = callPackage ../development/python-modules/htmltools { };
 
+  htpy = callPackage ../development/python-modules/htpy { };
+
   htseq = callPackage ../development/python-modules/htseq { };
 
   httmock = callPackage ../development/python-modules/httmock { };
