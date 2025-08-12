From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qrcodegen: init at 1.8.0
Date: Tue, 12 Aug 2025 03:50:24 +0000
Message-ID: <432987.patch.38e97881b023@nixpkgs.nixlore.dev>
In-Reply-To: <432987@nixpkgs.nixlore.dev>
References: <432987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432987/commits/38e97881b0232ca72ae8386139668718d1537570
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/qrcodegen/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/qrcodegen/default.nix

diff --git a/pkgs/development/python-modules/qrcodegen/default.nix b/pkgs/development/python-modules/qrcodegen/default.nix
new file mode 100644
index 000000000000..d7059a568dec
--- /dev/null
+++ b/pkgs/development/python-modules/qrcodegen/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  qrcodegen,
+  setuptools,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "qrcodegen";
+  pyproject = true;
+
+  inherit (qrcodegen)
+    version
+    src
+    ;
+
+  sourceRoot = "${src.name}/python";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "qrcodegen" ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.interpreter} qrcodegen-demo.py
+
+    runHook postCheck
+  '';
+
+  meta = {
+    inherit (qrcodegen.meta)
+      description
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19828a5367b9..997fa31e2c23 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15296,6 +15296,8 @@ self: super: with self; {
 
   qrcode-terminal = callPackage ../development/python-modules/qrcode-terminal { };
 
+  qrcodegen = callPackage ../development/python-modules/qrcodegen { qrcodegen = pkgs.qrcodegen; };
+
   qreactor = callPackage ../development/python-modules/qreactor { };
 
   qscintilla = self.qscintilla-qt5;
