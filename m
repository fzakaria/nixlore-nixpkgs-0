From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xbstrap: init at 0.36
Date: Wed, 12 Aug 2026 14:38:33 +0000
Message-ID: <551905.patch.31f7de9d20b7@nixpkgs.nixlore.dev>
In-Reply-To: <551905@nixpkgs.nixlore.dev>
References: <551905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551905/commits/31f7de9d20b79c1f355805bfe22f75a2bc54f21f
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbstrap/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/xb/xbstrap/package.nix

diff --git a/pkgs/by-name/xb/xbstrap/package.nix b/pkgs/by-name/xb/xbstrap/package.nix
new file mode 100644
index 000000000000..3375139d5854
--- /dev/null
+++ b/pkgs/by-name/xb/xbstrap/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  y4,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "xbstrap";
+  version = "0.36";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-k+V+5VEP86Nd99MK9G5zo++B7IFZ2vho3mGCUhKr3GQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace xbstrap/base.py \
+      --replace-fail 'y4_args = ["y4"]' 'y4_args = ["${lib.getBin y4}"]'
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    colorama
+    jsonschema
+    pyyaml
+    zstandard
+  ];
+
+  __structuredAttrs = true;
+
+  # has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/managarm/xbstrap/releases/tag/v${finalAttrs.version}";
+    description = "Build system for OS distributions";
+    homepage = "https://github.com/managarm/xbstrap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lzcunt
+    ];
+    mainProgram = "xbstrap";
+  };
+})
