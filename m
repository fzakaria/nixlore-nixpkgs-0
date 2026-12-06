From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.psrpcore: fix build with powershell 7.7.0
Date: Sun, 06 Dec 2026 17:28:34 +0000
Message-ID: <598381.patch.8d34e0e9412a@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/8d34e0e9412afac7d9abc9eaf7f92c887d618697
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/psrpcore/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/psrpcore/default.nix b/pkgs/development/python-modules/psrpcore/default.nix
index 67956f9ae858..b03e4fc70ef9 100644
--- a/pkgs/development/python-modules/psrpcore/default.nix
+++ b/pkgs/development/python-modules/psrpcore/default.nix
@@ -7,6 +7,7 @@
   powershell,
   pytestCheckHook,
   setuptools,
+  writableTmpDirAsHomeHook,
   xmldiff,
 }:
 
@@ -29,9 +30,15 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     powershell
     pytestCheckHook
+    writableTmpDirAsHomeHook
     xmldiff
   ];
 
+  disabledTests = [
+    # PowerShell 7.7 converts `[Decimal]1291921.101291` with full double precision
+    "test_runspace_with_pipeline_output"
+  ];
+
   pythonImportsCheck = [ "psrpcore" ];
 
   meta = {
