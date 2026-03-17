From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.approvaltests: 17.1.1 -> 17.2.1
Date: Tue, 17 Mar 2026 04:29:27 +0000
Message-ID: <500627.patch.ee3843cd37d7@nixpkgs.nixlore.dev>
In-Reply-To: <500627@nixpkgs.nixlore.dev>
References: <500627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500627/commits/ee3843cd37d7af97f05c4b49f103932e53da7d69
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/approvals/ApprovalTests.Python/compare/v17.1.1...v17.2.1

Changelog: https://github.com/approvals/ApprovalTests.Python/releases/tag/v17.2.1
---
 .../development/python-modules/approvaltests/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/approvaltests/default.nix b/pkgs/development/python-modules/approvaltests/default.nix
index e53ddc829b01..45560104fcda 100644
--- a/pkgs/development/python-modules/approvaltests/default.nix
+++ b/pkgs/development/python-modules/approvaltests/default.nix
@@ -20,21 +20,18 @@
 
 buildPythonPackage rec {
   pname = "approvaltests";
-  version = "17.1.1";
+  version = "17.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "approvals";
     repo = "ApprovalTests.Python";
     tag = "v${version}";
-    hash = "sha256-G5DcD1Xw3al9JOBPhGwmMttifPYTDjEQrcS2H3AXbiU=";
+    hash = "sha256-fHvnMrwATmwXkSp+WI2v4f885iycgJzEmWD0nPiBMbg=";
   };
 
   postPatch = ''
-    test -f setup.py || mv setup/setup.py .
-    touch setup/__init__.py
-    substituteInPlace setup.py \
-      --replace-fail "from setup_utils" "from setup.setup_utils"
+    test -f setup.py || mv setup/setup.publish.py setup.py
 
     patchShebangs internal_documentation/scripts
   '';
