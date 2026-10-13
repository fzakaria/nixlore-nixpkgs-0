From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aw-core: use writableTmpDirAsHomeHook
Date: Tue, 13 Oct 2026 02:26:23 +0000
Message-ID: <573451.patch.b198eebb4717@nixpkgs.nixlore.dev>
In-Reply-To: <573451@nixpkgs.nixlore.dev>
References: <573451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573451/commits/b198eebb471703e186c27ca44da4921f2c65eef6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aw-core/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aw-core/default.nix b/pkgs/development/python-modules/aw-core/default.nix
index df2e45e030f5..6a501aee0492 100644
--- a/pkgs/development/python-modules/aw-core/default.nix
+++ b/pkgs/development/python-modules/aw-core/default.nix
@@ -15,6 +15,7 @@
   timeslot,
   click,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
   gitUpdater,
 }:
 
@@ -63,12 +64,10 @@ buildPythonPackage rec {
     "platformdirs"
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    # Fake home folder for tests that write to $HOME
-    export HOME="$TMPDIR"
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "aw_core" ];
 
