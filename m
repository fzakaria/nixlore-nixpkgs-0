From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tantivy: 0.25.1 -> 0.26.0
Date: Tue, 05 May 2026 15:40:00 +0000
Message-ID: <516918.patch.429e622a7eb5@nixpkgs.nixlore.dev>
In-Reply-To: <516918@nixpkgs.nixlore.dev>
References: <516918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516918/commits/429e622a7eb5dd69d08f2620db82ec1d0c742ffc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tantivy/default.nix        | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/tantivy/default.nix b/pkgs/development/python-modules/tantivy/default.nix
index 3b7b9a700139..18fbadb40fd6 100644
--- a/pkgs/development/python-modules/tantivy/default.nix
+++ b/pkgs/development/python-modules/tantivy/default.nix
@@ -13,26 +13,22 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tantivy";
-  version = "0.25.1";
+  version = "0.26.0";
   pyproject = true;
+  __structuredAttrs = true;
 
-  # # Python sources are not on the main GitHub repo
-  # src = fetchPypi {
-  #   inherit pname version;
-  #   hash = "sha256-aKMxRpmn0Y/PM4tSuujORql93hEoo+R+M/pNt/cfJl4=";
-  # };
   src = fetchFromGitHub {
     owner = "quickwit-oss";
     repo = "tantivy-py";
-    tag = version;
-    hash = "sha256-rayr38TfBYCKDddJabhC+r/jIyqJtpKct81h1z8YPFw=";
+    tag = finalAttrs.version;
+    hash = "sha256-VmymAxkGPFwqmsy5Y9d1/vBGUUU3xeSEteJLQIMt0FY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-xJdAD/E17mzTkRq5wwNxYtNtv386U1xD4mJhY0LiZFE=";
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-RXpwDEd7RmsSySMHZJy0wH56cp+tNgimjMNSNE55Zv4=";
   };
 
   nativeBuildInputs = [
@@ -62,8 +58,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Official Python bindings for the Tantivy search engine";
-    homepage = "https://pypi.org/project/tantivy/";
+    homepage = "https://pypi.org/project/tantivy";
+    changelog = "https://github.com/quickwit-oss/tantivy-py/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
