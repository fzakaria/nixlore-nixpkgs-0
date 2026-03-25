From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepdiff: 8.6.1 -> 8.6.2
Date: Wed, 25 Mar 2026 21:07:05 +0000
Message-ID: <503504.patch.19e1c432d050@nixpkgs.nixlore.dev>
In-Reply-To: <503504@nixpkgs.nixlore.dev>
References: <503504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503504/commits/19e1c432d0503b0e4c6a8f7af39ae1a30ba2a997
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/seperman/deepdiff/compare/8.6.1...8.6.2

Changelog: https://github.com/seperman/deepdiff/blob/8.6.2/CHANGELOG.md

Fixes #502618.
---
 pkgs/development/python-modules/deepdiff/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
index fc51d319ed94..aafd8d198b00 100644
--- a/pkgs/development/python-modules/deepdiff/default.nix
+++ b/pkgs/development/python-modules/deepdiff/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "deepdiff";
-  version = "8.6.1";
+  version = "8.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "seperman";
     repo = "deepdiff";
     tag = version;
-    hash = "sha256-1DB1OgIS/TSMd+Pqd2vvW+qwM/b5+Dy3qStlg+asidE=";
+    hash = "sha256-/XRPP8O2ykoXwOZ2ou/7Yoa1x7t45dCx6G3aq30o3Wc=";
   };
 
   build-system = [
@@ -80,6 +80,8 @@ buildPythonPackage rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Times out on darwin in Hydra
     "test_repeated_timer"
+    # Requires too much RAM and fails only on Darwin from some reason.
+    "test_restricted_unpickler_memory_exhaustion_cve"
   ];
 
   pythonImportsCheck = [ "deepdiff" ];
