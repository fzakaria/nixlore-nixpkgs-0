From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.xmlsec: 1.3.17 -> 1.3.18
Date: Tue, 17 Nov 2026 09:43:34 +0000
Message-ID: <589427.patch.4ab4792918d0@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/4ab4792918d088cbb19c973e99783398829aae88
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xmlsec/python-xmlsec/releases/tag/1.3.18
---
 .../python-modules/xmlsec/default.nix         | 26 +++----------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
index b2d1367f8ba8..657d199736df 100644
--- a/pkgs/development/python-modules/xmlsec/default.nix
+++ b/pkgs/development/python-modules/xmlsec/default.nix
@@ -28,36 +28,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xmlsec";
-  version = "1.3.17";
+  version = "1.3.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xmlsec";
     repo = "python-xmlsec";
     tag = finalAttrs.version;
-    hash = "sha256-p3V75DLUI2PKdharP3/0HrKOgma9Kh3lAOZLRAQjo80=";
+    hash = "sha256-dRenBPdX8b4RDy2V6tr1uoMWNl30ZKuSjepzHKeO35Q=";
   };
 
-  patches = [
-    # https://github.com/lsh123/xmlsec/issues/1148
-    # https://github.com/xmlsec/python-xmlsec/pull/422
-    (fetchpatch {
-      name = "xmlsec-1.3.11-test-compatibility.patch";
-      url = "https://github.com/xmlsec/python-xmlsec/commit/5e8b4e6aa133c358b8aaf8e17ceb5b3b7fea78e8.patch";
-      includes = [
-        "src/*"
-        "tests/*"
-      ];
-      hash = "sha256-+J2L6oq802/534qIDvFqsWYfn9LExRlXXIeDvVqZEYk=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "lxml==" "lxml>=" \
-      --replace-fail "setuptools==" "setuptools>="
-  '';
-
   build-system = [
     pkgconfig
     setuptools-scm
@@ -77,7 +57,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [ lxml ];
 
   nativeCheckInputs = [
-    hypothesis
+    # hypothesis
     pytestCheckHook
   ];
 
