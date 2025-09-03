From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.pywebview: fix build on darwin
Date: Wed, 03 Sep 2025 04:57:51 +0000
Message-ID: <439766.patch.6b13435275cd@nixpkgs.nixlore.dev>
In-Reply-To: <439766@nixpkgs.nixlore.dev>
References: <439766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439766/commits/6b13435275cd2bae81d37a50d7c259accd8f2c11
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywebview/default.nix            | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
index ff19b1a035ed..e222b552addb 100644
--- a/pkgs/development/python-modules/pywebview/default.nix
+++ b/pkgs/development/python-modules/pywebview/default.nix
@@ -9,6 +9,12 @@
   qtpy,
   six,
   typing-extensions,
+  stdenv,
+  pyobjc-core,
+  pyobjc-framework-Cocoa,
+  pyobjc-framework-Quartz,
+  pyobjc-framework-Security,
+  pyobjc-framework-WebKit,
 }:
 
 buildPythonPackage rec {
@@ -32,6 +38,13 @@ buildPythonPackage rec {
     qtpy
     six
     typing-extensions
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    pyobjc-core
+    pyobjc-framework-Cocoa
+    pyobjc-framework-Quartz
+    pyobjc-framework-Security
+    pyobjc-framework-WebKit
   ];
 
   pythonImportsCheck = [ "webview" ];
