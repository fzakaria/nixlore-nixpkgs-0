From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.outlines: fix tests on Python 3.14
Date: Tue, 08 Dec 2026 13:02:09 +0000
Message-ID: <599233.patch.2b60683b482a@nixpkgs.nixlore.dev>
In-Reply-To: <599233@nixpkgs.nixlore.dev>
References: <599233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599233/commits/2b60683b482aeefc61ec4638c11092672ee714d0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/outlines/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
index b9fcdc447fa7..d58eda455f3d 100644
--- a/pkgs/development/python-modules/outlines/default.nix
+++ b/pkgs/development/python-modules/outlines/default.nix
@@ -40,7 +40,6 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
-  tensorflow,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -119,12 +118,14 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-mock
     pytestCheckHook
-    tensorflow
   ];
 
   pytestFlags = [
     # FutureWarning: functools.partial will be a method descriptor in future Python versions; wrap it in enum.member() if you want to preserve the old behavior
     "-Wignore::FutureWarning"
+
+    # DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16
+    "-Wignore:'asyncio.iscoroutinefunction' is deprecated:DeprecationWarning"
   ];
 
   disabledTests = [
