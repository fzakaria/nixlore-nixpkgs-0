From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.gedcom7: init at 1.2.0
Date: Thu, 24 Sep 2026 10:48:21 +0000
Message-ID: <566475.patch.8c7d94e943fd@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/8c7d94e943fd054a718f80639598c1fe06243943
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DavidMStraub/python-gedcom7
---
 .../python-modules/gedcom7/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/gedcom7/default.nix

diff --git a/pkgs/development/python-modules/gedcom7/default.nix b/pkgs/development/python-modules/gedcom7/default.nix
new file mode 100644
index 000000000000..e60e02fd4438
--- /dev/null
+++ b/pkgs/development/python-modules/gedcom7/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gedcom7";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidMStraub";
+    repo = "python-gedcom7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HAbYFkvme1Mkq58yitb28DMSEQzTO/cajZ+NTjR6GWE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "gedcom7" ];
+
+  meta = {
+    description = "GEDCOM 7 parser and serializer for Python";
+    homepage = "https://github.com/DavidMStraub/python-gedcom7";
+    changelog = "https://github.com/DavidMStraub/python-gedcom7/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b67745b138bc..92711f5a44e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6767,6 +6767,8 @@ self: super: with self; {
     }
   );
 
+  gedcom7 = callPackage ../development/python-modules/gedcom7 { };
+
   gehomesdk = callPackage ../development/python-modules/gehomesdk { };
 
   gekitchen = callPackage ../development/python-modules/gekitchen { };
