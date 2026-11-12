From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-encryption-sdk-cli: fix build with Python 3.14
Date: Thu, 12 Nov 2026 11:28:25 +0000
Message-ID: <587144.patch.01dfbf89ce8f@nixpkgs.nixlore.dev>
In-Reply-To: <587144@nixpkgs.nixlore.dev>
References: <587144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587144/commits/01dfbf89ce8f8975d9da5bbfac5666d17bcad961
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 is now the default python3, and argparse rejects nested
mutually exclusive groups, which broke the CLI and its tests:

Related: #521373
Related: https://github.com/aws/aws-encryption-sdk-cli/issues/434
Hydra: https://hydra.nixos.org/build/352568565
ZHF: #584347
---
 .../aw/aws-encryption-sdk-cli/package.nix     |  6 ++++++
 .../python314-argparse.patch                  | 21 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-encryption-sdk-cli/python314-argparse.patch

diff --git a/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
index 81535cc69bff..f84188db63a5 100644
--- a/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
+++ b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
@@ -18,6 +18,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-FfLgR7gocZ0cLV7bxqvKNI+Fs7kQF0XhR3zf6tHXwOE=";
   };
 
+  patches = [
+    # Python 3.14 forbids nested mutually exclusive argparse groups
+    # https://github.com/aws/aws-encryption-sdk-cli/issues/434
+    ./python314-argparse.patch
+  ];
+
   pythonRelaxDeps = [ "aws-encryption-sdk" ];
 
   build-system = with python3Packages; [
diff --git a/pkgs/by-name/aw/aws-encryption-sdk-cli/python314-argparse.patch b/pkgs/by-name/aw/aws-encryption-sdk-cli/python314-argparse.patch
new file mode 100644
index 000000000000..fab918b55385
--- /dev/null
+++ b/pkgs/by-name/aw/aws-encryption-sdk-cli/python314-argparse.patch
@@ -0,0 +1,21 @@
+diff --git a/src/aws_encryption_sdk_cli/internal/arg_parsing.py b/src/aws_encryption_sdk_cli/internal/arg_parsing.py
+index 8926458..b013d77 100644
+--- a/src/aws_encryption_sdk_cli/internal/arg_parsing.py
++++ b/src/aws_encryption_sdk_cli/internal/arg_parsing.py
+@@ -176,14 +176,11 @@ def _build_parser():
+ 
+     # For each argument added to this group, a dummy redirect argument must
+     # be added to the parent parser for each long form option string.
+-    version_or_action = parser.add_mutually_exclusive_group(required=True)
++    operating_action = parser.add_mutually_exclusive_group(required=True)
+ 
+-    version_or_action.add_argument("--version", action="version", version=_version_report())
++    operating_action.add_argument("--version", action="version", version=_version_report())
+     parser.add_dummy_redirect_argument("--version")
+ 
+-    # For each argument added to this group, a dummy redirect argument must
+-    # be added to the parent parser for each long form option string.
+-    operating_action = version_or_action.add_mutually_exclusive_group()
+     operating_action.add_argument(
+         "-e", "--encrypt", dest="action", action="store_const", const="encrypt", help="Encrypt data"
+     )
