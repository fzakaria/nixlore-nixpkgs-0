From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] python3Packages.extruct: use finalAttrs
Date: Mon, 05 Jan 2026 12:39:05 +0000
Message-ID: <477139.patch.3a3733abc81a@nixpkgs.nixlore.dev>
In-Reply-To: <477139@nixpkgs.nixlore.dev>
References: <477139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477139/commits/3a3733abc81a5036e899ce086cf43a0da73be208
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/extruct/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/extruct/default.nix b/pkgs/development/python-modules/extruct/default.nix
index 6b8718b46bbe..24e1835f8859 100644
--- a/pkgs/development/python-modules/extruct/default.nix
+++ b/pkgs/development/python-modules/extruct/default.nix
@@ -16,7 +16,7 @@
   w3lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "extruct";
   version = "0.18.0";
   pyproject = true;
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "scrapinghub";
     repo = "extruct";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-hUSlIlWxrsxGLCE8/DAGSqxx9+7TEkynmXrVnXGjDQ8=";
   };
 
@@ -60,8 +60,8 @@ buildPythonPackage rec {
     description = "Extract embedded metadata from HTML markup";
     mainProgram = "extruct";
     homepage = "https://github.com/scrapinghub/extruct";
-    changelog = "https://github.com/scrapinghub/extruct/blob/v${version}/HISTORY.rst";
+    changelog = "https://github.com/scrapinghub/extruct/blob/v${finalAttrs.version}/HISTORY.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
