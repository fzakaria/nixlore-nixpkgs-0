From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setproctitle: convert to finalAttrs, clean up tests
Date: Fri, 23 Oct 2026 22:11:04 +0000
Message-ID: <578072.patch.ba0977023fb5@nixpkgs.nixlore.dev>
In-Reply-To: <578072@nixpkgs.nixlore.dev>
References: <578072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578072/commits/ba0977023fb5874d6de3ca52cdeeb85e4e3caad9
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../python-modules/setproctitle/default.nix           | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
index 59916d6f22d6..e4824f8199ce 100644
--- a/pkgs/development/python-modules/setproctitle/default.nix
+++ b/pkgs/development/python-modules/setproctitle/default.nix
@@ -8,7 +8,7 @@
   stdenv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "setproctitle";
   version = "1.3.8";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "dvarrazzo";
     repo = "py-setproctitle";
-    tag = "version-${version}";
+    tag = "version-${finalAttrs.version}";
     hash = "sha256-PGTaK9/Wwd5Lp2tZCVSrnPkfVwWvJIq8rWNQ83OH/eI=";
   };
 
@@ -30,9 +30,6 @@ buildPythonPackage rec {
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # Setting the process title fails on macOS in the Nix builder environment (regardless of sandboxing)
     "test_setproctitle_darwin"
-    # *** multi-threaded process forked ***; crashed on child side of fork pre-exec. fork without exec is unsafe.
-    "test_fork_segfault"
-    "test_thread_fork_segfault"
   ];
 
   pythonImportsCheck = [ "setproctitle" ];
@@ -40,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "Allows a process to change its title (as displayed by system tools such as ps and top)";
     homepage = "https://github.com/dvarrazzo/py-setproctitle";
-    changelog = "https://github.com/dvarrazzo/py-setproctitle/blob/${src.tag}/HISTORY.rst";
+    changelog = "https://github.com/dvarrazzo/py-setproctitle/blob/${finalAttrs.src.tag}/HISTORY.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ exi ];
   };
-}
+})
