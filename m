From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.microsoft-kiota-abstractions: add passthru.updateScript
Date: Tue, 12 Aug 2025 21:13:33 +0000
Message-ID: <433206.patch.fc53e072de72@nixpkgs.nixlore.dev>
In-Reply-To: <433206@nixpkgs.nixlore.dev>
References: <433206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433206/commits/fc53e072de722037f2a70eff5830cb06dcaf5efc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../microsoft-kiota-abstractions/default.nix               | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix b/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
index 2abb98854bdf..6415d4d9ccb8 100644
--- a/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
@@ -10,6 +10,7 @@
   pytestCheckHook,
   pythonOlder,
   std-uritemplate,
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -52,10 +53,14 @@ buildPythonPackage rec {
   # detects the wrong tag on the repo
   passthru.skipBulkUpdate = true;
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "microsoft-kiota-abstractions-v";
+  };
+
   meta = with lib; {
     description = "Abstractions library for Kiota generated Python clients";
     homepage = "https://github.com/microsoft/kiota-python/tree/main/packages/abstractions/";
-    changelog = "https://github.com/microsoft/kiota-python/releases/tag/microsoft-kiota-abstractions-${src.tag}";
+    changelog = "https://github.com/microsoft/kiota-python/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
