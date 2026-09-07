From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.defcon: modernize
Date: Mon, 07 Sep 2026 11:25:18 +0000
Message-ID: <560844.patch.b58a7212341b@nixpkgs.nixlore.dev>
In-Reply-To: <560844@nixpkgs.nixlore.dev>
References: <560844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560844/commits/b58a7212341b9850876b9647f191028791d1b522
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/defcon/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/defcon/default.nix b/pkgs/development/python-modules/defcon/default.nix
index f7ba5f176b0e..94776ee4149d 100644
--- a/pkgs/development/python-modules/defcon/default.nix
+++ b/pkgs/development/python-modules/defcon/default.nix
@@ -9,13 +9,15 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "defcon";
   version = "0.12.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-Jd/n/QFSzPKSyxkNGSikfViImcILBGhUKT4DnhyT5eA=";
   };
 
@@ -42,8 +44,8 @@ buildPythonPackage rec {
   meta = {
     description = "Set of UFO based objects for use in font editing applications";
     homepage = "https://github.com/robotools/defcon";
-    changelog = "https://github.com/robotools/defcon/releases/tag/${version}";
+    changelog = "https://github.com/robotools/defcon/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sternenseemann ];
   };
-}
+})
