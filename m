From: "Agil Mammadov" <mammadovagil@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nnote: init at 0.1.3
Date: Tue, 21 Apr 2026 13:53:41 +0000
Message-ID: <512095.patch.726c36a210db@nixpkgs.nixlore.dev>
In-Reply-To: <512095@nixpkgs.nixlore.dev>
References: <512095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512095/commits/726c36a210db393aacf3afa33ac8d0050e385339
X-GitHub-Login: stiermid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nnote: format

nnote: add __structuredAttrs

Co-authored-by: Thomas Butter <thomas@gmx.net>

nnote: fix formatting
---
 pkgs/by-name/nn/nnote/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/nn/nnote/package.nix

diff --git a/pkgs/by-name/nn/nnote/package.nix b/pkgs/by-name/nn/nnote/package.nix
new file mode 100644
index 000000000000..db85607672dd
--- /dev/null
+++ b/pkgs/by-name/nn/nnote/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nnote";
+  version = "0.1.3";
+  __structuredAttrs = true;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-NDxZJpXQGOgkYXZyp3dTFja87tPXJ5j9b9rGvawTIRE=";
+  };
+
+  pyproject = true;
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    pyyaml
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "A CLI note taker";
+    homepage = "https://github.com/stiermid/nnote";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    mainProgram = "nnote";
+  };
+}
