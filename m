From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.kaggle: cleanup
Date: Thu, 13 Aug 2026 10:43:46 +0000
Message-ID: <552239.patch.c5572d0112d0@nixpkgs.nixlore.dev>
In-Reply-To: <552239@nixpkgs.nixlore.dev>
References: <552239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552239/commits/c5572d0112d03ad971d87db8ec03231761fc539d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kaggle/default.nix           | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index 4b2f24d2a3e9..d336af199da2 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -1,30 +1,35 @@
 {
-  bleach,
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
+
+  # dependencies
+  bleach,
   jupytext,
   kagglesdk,
-  lib,
   packaging,
   protobuf,
   python-dateutil,
   python-dotenv,
   python-slugify,
-  pytestCheckHook,
   requests,
   six,
   tqdm,
   urllib3,
+
+  # tests
+  pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "kaggle";
   version = "2.2.4";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Kaggle";
@@ -68,7 +73,7 @@ buildPythonPackage (finalAttrs: {
     description = "Official Kaggle CLI";
     mainProgram = "kaggle";
     homepage = "https://github.com/Kaggle/kaggle-cli";
-    changelog = "https://github.com/Kaggle/kaggle-cli/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/Kaggle/kaggle-cli/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ daniel-fahey ];
   };
