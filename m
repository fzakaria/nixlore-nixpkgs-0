From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/65] passagemath: pin memory-allocator to 0.1.4
Date: Wed, 11 Nov 2026 18:51:39 +0000
Message-ID: <586858.patch.c5788f6cb7dc@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/c5788f6cb7dcc4979cbe52048ba837df985b2aa4
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../downgrades/memory-allocator/default.nix   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/downgrades/memory-allocator/default.nix

diff --git a/pkgs/development/python-modules/passagemath/downgrades/memory-allocator/default.nix b/pkgs/development/python-modules/passagemath/downgrades/memory-allocator/default.nix
new file mode 100644
index 000000000000..27b8f71b1adc
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/downgrades/memory-allocator/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cython,
+  ...
+}:
+buildPythonPackage rec {
+  name = "memory-allocator";
+  version = "0.1.4";
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  src = fetchFromGitHub {
+    owner = "sagemath";
+    repo = "memory_allocator";
+    tag = "v${version}";
+    hash = "sha256-lwZgMTIkgRorSHZhm5J0s4UmReAw6ENt354fWivs2hA=";
+  };
+
+  meta = {
+    description = "Extension class to allocate memory easily with Cython";
+    homepage = "https://github.com/sagemath/memory_allocator/";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.lgpl3Plus;
+  };
+}
