From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/65] passagemath: pin mpmath to 1.3.0
Date: Wed, 11 Nov 2026 18:51:40 +0000
Message-ID: <586858.patch.48e88155584d@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/48e88155584d2c8ab6853a8cfadce4ab75ecdce4
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/downgrades/mpmath/default.nix | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/downgrades/mpmath/default.nix

diff --git a/pkgs/development/python-modules/passagemath/downgrades/mpmath/default.nix b/pkgs/development/python-modules/passagemath/downgrades/mpmath/default.nix
new file mode 100644
index 000000000000..d3ab9cde5898
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/downgrades/mpmath/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  ...
+}:
+buildPythonPackage {
+  name = "mpmath";
+  version = "1.3.0";
+  pyproject = true;
+
+  build-system = [
+    setuptools
+  ];
+
+  src = fetchFromGitHub {
+    owner = "mpmath";
+    repo = "mpmath";
+    tag = "1.3.0";
+    hash = "sha256-9BGcaC3TyolGeO65/H42T/WQY6z5vc1h+MA+8MGFChU=";
+  };
+
+  meta = {
+    description = "Pure-Python library for multiprecision floating arithmetic";
+    homepage = "https://mpmath.org/";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.bsd3;
+  };
+}
