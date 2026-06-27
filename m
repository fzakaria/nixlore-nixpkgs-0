From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-remote-codecommit: test against awscli instead of awscli2
Date: Sat, 27 Jun 2026 13:56:10 +0000
Message-ID: <536046.patch.7c63868ac22e@nixpkgs.nixlore.dev>
In-Reply-To: <536046@nixpkgs.nixlore.dev>
References: <536046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536046/commits/7c63868ac22eac746f5207044eaa56c74a54fd44
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream uses awscli for tests. including awscli2 causes unrelated
breakage due to its vendored botocore. swapping to awscli to match
upstream resolves.
---
 pkgs/by-name/gi/git-remote-codecommit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-remote-codecommit/package.nix b/pkgs/by-name/gi/git-remote-codecommit/package.nix
index 2c714f837989..10ec05a8a88c 100644
--- a/pkgs/by-name/gi/git-remote-codecommit/package.nix
+++ b/pkgs/by-name/gi/git-remote-codecommit/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  awscli2,
+  awscli,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [ botocore ];
 
   nativeCheckInputs = [
-    awscli2
+    awscli
   ]
   ++ (with python3Packages; [
     pytestCheckHook
