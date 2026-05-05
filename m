From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plover_5: don't propagate qtbase
Date: Tue, 05 May 2026 10:02:58 +0000
Message-ID: <516806.patch.0a2d15499c31@nixpkgs.nixlore.dev>
In-Reply-To: <516806@nixpkgs.nixlore.dev>
References: <516806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516806/commits/0a2d15499c31c2b1045740194397f1dd8c96a882
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qtbase` is not a Python package.
Placing it inside `dependencies` is not sensible.

In addition,
it requires its direct dependent package to configure Qt arg wrapping,
which must never be propagated to indirect reverse dependencies.
---
 pkgs/development/python-modules/plover/5.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
index 45899b201b7a..460a7e8fb14e 100644
--- a/pkgs/development/python-modules/plover/5.nix
+++ b/pkgs/development/python-modules/plover/5.nix
@@ -79,7 +79,6 @@ buildPythonPackage (finalAttrs: {
     pyserial
     pyside6
     plover-stroke
-    qtbase
     readme-renderer
     requests-cache
     requests-futures
@@ -93,6 +92,10 @@ buildPythonPackage (finalAttrs: {
     wrapQtAppsHook
   ];
 
+  buildInputs = [
+    qtbase
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     versionCheckHook
