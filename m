From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-cli: 1.44.21 -> 1.46.3
Date: Sat, 21 Nov 2026 09:08:31 +0000
Message-ID: <591215.patch.7ff93146d522@nixpkgs.nixlore.dev>
In-Reply-To: <591215@nixpkgs.nixlore.dev>
References: <591215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591215/commits/7ff93146d5221cf6793e6aa4fa822545e66adeda
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 7eb4ed29690a..d2cc4bede471 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -5,8 +5,6 @@
   groff,
   less,
   nix-update-script,
-  testers,
-  awscli,
   versionCheckHook,
 }:
 
@@ -15,14 +13,14 @@ let
     pname = "awscli";
     # N.B: if you change this, change botocore and boto3 to a matching version too
     # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.44.21";
+    version = "1.46.3";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "aws";
       repo = "aws-cli";
       tag = finalAttrs.version;
-      hash = "sha256-yQFK1YjehmACZGMXfMQLc5OiiIGDO08OtwFSpaRyi58=";
+      hash = "sha256-0QtGw6bWjs8u/9GjQzBh37yAu7aFJ57EX+2oiOJvbIk=";
     };
 
     pythonRelaxDeps = [
@@ -36,13 +34,13 @@ let
     ];
 
     dependencies = with python3Packages; [
-      botocore
       docutils
-      s3transfer
       pyyaml
       colorama
       rsa
-
+      jmespath
+      python-dateutil
+      urllib3
       groff
       less
     ];
@@ -62,7 +60,6 @@ let
     installCheckPhase = ''
       runHook preInstallCheck
 
-      $out/bin/aws --version | grep "${python3Packages.botocore.version}"
       $out/bin/aws --version | grep "${finalAttrs.version}"
 
       runHook postInstallCheck
