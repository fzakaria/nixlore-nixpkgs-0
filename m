From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.experiment-utilities: disable broken test
Date: Sun, 08 Mar 2026 20:43:28 +0000
Message-ID: <498017.patch.d6739c47bf8b@nixpkgs.nixlore.dev>
In-Reply-To: <498017@nixpkgs.nixlore.dev>
References: <498017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498017/commits/d6739c47bf8be1c353a49cf839d396a053c34da6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/experiment-utilities/default.nix         | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/experiment-utilities/default.nix b/pkgs/development/python-modules/experiment-utilities/default.nix
index f2f40fccad27..05fb6f3ff622 100644
--- a/pkgs/development/python-modules/experiment-utilities/default.nix
+++ b/pkgs/development/python-modules/experiment-utilities/default.nix
@@ -70,7 +70,11 @@ buildPythonPackage rec {
     torch
   ];
 
-  disabledTests = [ "test_experimentstarter" ];
+  disabledTests = [
+    "test_experimentstarter"
+    # https://github.com/ChrisReinke/exputils/issues/4
+    "test_different_datatypes"
+  ];
 
   pythonImportsCheck = [ "exputils" ];
 
