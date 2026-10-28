From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.interegular: disable performance sensitive test
Date: Wed, 28 Oct 2026 17:51:57 +0000
Message-ID: <580158.patch.8b550c67357e@nixpkgs.nixlore.dev>
In-Reply-To: <580158@nixpkgs.nixlore.dev>
References: <580158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580158/commits/8b550c67357ea32fe343c2fa64b03bf00ad35cef
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/interegular/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/interegular/default.nix b/pkgs/development/python-modules/interegular/default.nix
index 477cd8aaf0d2..bf84f745524f 100644
--- a/pkgs/development/python-modules/interegular/default.nix
+++ b/pkgs/development/python-modules/interegular/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # perf sensitive
+    "test_slow_example"
+  ];
+
   meta = {
     description = "Library to check a subset of python regexes for intersections";
     homepage = "https://github.com/MegaIng/interegular";
