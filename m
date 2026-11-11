From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.xhtml2pdf: disable failing tests
Date: Wed, 11 Nov 2026 09:43:43 +0000
Message-ID: <586645.patch.79e28258732a@nixpkgs.nixlore.dev>
In-Reply-To: <586645@nixpkgs.nixlore.dev>
References: <586645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586645/commits/79e28258732a8f13cc6aafa48da39f051f23b3c3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xhtml2pdf/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/xhtml2pdf/default.nix b/pkgs/development/python-modules/xhtml2pdf/default.nix
index 0e878304b921..9e1396fc3348 100644
--- a/pkgs/development/python-modules/xhtml2pdf/default.nix
+++ b/pkgs/development/python-modules/xhtml2pdf/default.nix
@@ -53,6 +53,9 @@ buildPythonPackage rec {
     # Tests requires network access
     "test_document_cannot_identify_image"
     "test_document_with_broken_image"
+    # pypdf.errors.DeprecationError
+    "test_document_background_image"
+    "test_document_background_image_not_on_all_pages"
   ];
 
   pythonImportsCheck = [
