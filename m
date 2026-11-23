From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fiona: ignore some warnings in tests
Date: Mon, 23 Nov 2026 07:57:38 +0000
Message-ID: <592000.patch.ca0bac7d1731@nixpkgs.nixlore.dev>
In-Reply-To: <592000@nixpkgs.nixlore.dev>
References: <592000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592000/commits/ca0bac7d1731f33bb48c636cc15d01bf7b071477
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fiona/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
index 53ff21fdfa53..3b927340ee2e 100644
--- a/pkgs/development/python-modules/fiona/default.nix
+++ b/pkgs/development/python-modules/fiona/default.nix
@@ -101,6 +101,8 @@ buildPythonPackage (finalAttrs: {
   pytestFlags = [
     # UserWarning: The parameter --where is used more than once. Remove its duplicate as parameters should be unique.
     "-Wignore::UserWarning"
+    # DeprecationWarning: 'get_text_stream' is deprecated and will be removed in Click 9.0.
+    "-Wignore::DeprecationWarning"
   ];
 
   disabledTests = [
