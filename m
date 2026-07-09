From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vdirsyncer: add NixOS test
Date: Thu, 09 Jul 2026 10:18:32 +0000
Message-ID: <539935.patch.ddc0c1cf5db9@nixpkgs.nixlore.dev>
In-Reply-To: <539935@nixpkgs.nixlore.dev>
References: <539935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539935/commits/ddc0c1cf5db98e5c23cfda46d811eda8cb5c21af
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vdirsyncer/default.nix            | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 2b31b2e4b0f7..f27382228ab9 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -23,7 +23,8 @@
   trustme,
   aioresponses,
   vdirsyncer,
-  testers,
+  versionCheckHook,
+  nixosTests,
 }:
 
 buildPythonPackage rec {
@@ -73,7 +74,14 @@ buildPythonPackage rec {
     "test_verbosity"
   ];
 
-  passthru.tests.version = testers.testVersion { package = vdirsyncer; };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.tests = {
+    vdirsyncer = nixosTests.vdirsyncer;
+  };
 
   meta = {
     description = "Synchronize calendars and contacts";
