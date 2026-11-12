From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.raygeo: pypi -> github
Date: Thu, 12 Nov 2026 17:41:31 +0000
Message-ID: <587278.patch.0b3c06426587@nixpkgs.nixlore.dev>
In-Reply-To: <587278@nixpkgs.nixlore.dev>
References: <587278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587278/commits/0b3c0642658777717e25f0093d16c6844f913185
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/raygeo/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/raygeo/default.nix b/pkgs/development/python-modules/raygeo/default.nix
index 53cdda0eaf2a..bc01a30076bc 100644
--- a/pkgs/development/python-modules/raygeo/default.nix
+++ b/pkgs/development/python-modules/raygeo/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   cargo,
   rustc,
   rustPlatform,
@@ -18,14 +18,16 @@ buildPythonPackage (finalAttrs: {
   version = "1.68.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-HrWFyXg2MdpNSm+KyKoAVo5PSEfeNFShMS7N3n7HZzk=";
+  src = fetchFromGitHub {
+    owner = "barebaric";
+    repo = "raygeo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MBy5lKXwAK+gobegNEKUdBLuh1br6z778wLMcYCqk0g=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-h8kwp7kK6qzrjjUBOa5wjn6oWSnMHFk/xqPAFtu0A7I=";
+    hash = "sha256-3LkEttV4JYGxtEmIZCtihE6LZRP0F0naitb19OARtB8=";
   };
 
   nativeBuildInputs = [
@@ -54,6 +56,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "High-performance 2D/3D geometry library backed by Rust";
     homepage = "https://github.com/barebaric/raygeo";
+    changelog = "https://github.com/barebaric/raygeo/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kanagawamarcos ];
   };
