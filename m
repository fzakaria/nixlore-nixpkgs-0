From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.extension-helpers: migrate to finalAttrs
Date: Wed, 30 Sep 2026 11:17:19 +0000
Message-ID: <568600.patch.367c81f85453@nixpkgs.nixlore.dev>
In-Reply-To: <568600@nixpkgs.nixlore.dev>
References: <568600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568600/commits/367c81f85453d79d8044531124d8d96e043dd73f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/extension-helpers/default.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/extension-helpers/default.nix b/pkgs/development/python-modules/extension-helpers/default.nix
index ef452a2ab3eb..cbc0321b561d 100644
--- a/pkgs/development/python-modules/extension-helpers/default.nix
+++ b/pkgs/development/python-modules/extension-helpers/default.nix
@@ -12,7 +12,7 @@
   wheel,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "extension-helpers";
   version = "1.5.0";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "extension-helpers";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HHFz4GYWVgnIHx8hXIWHY1sKEfF6UhTK4sJJ3YfKB4A=";
   };
 
@@ -54,8 +54,8 @@ buildPythonPackage rec {
   meta = {
     description = "Helpers to assist with building Python packages with compiled C/Cython extensions";
     homepage = "https://github.com/astropy/extension-helpers";
-    changelog = "https://github.com/astropy/extension-helpers/blob/${src.tag}/CHANGES.md";
+    changelog = "https://github.com/astropy/extension-helpers/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
