From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bibletime: 3.1.1 -> 3.2.0
Date: Fri, 02 Oct 2026 10:58:06 +0000
Message-ID: <569398.patch.99e09b229d33@nixpkgs.nixlore.dev>
In-Reply-To: <569398@nixpkgs.nixlore.dev>
References: <569398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569398/commits/99e09b229d333d8a422ba6f99961cf3c9a0f721e
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibletime/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bibletime/package.nix b/pkgs/by-name/bi/bibletime/package.nix
index 61e7063f4324..142306fd6ed1 100644
--- a/pkgs/by-name/bi/bibletime/package.nix
+++ b/pkgs/by-name/bi/bibletime/package.nix
@@ -13,6 +13,7 @@
   qt6,
   stdenv,
   sword,
+  fetchpatch,
 }:
 
 let
@@ -20,20 +21,28 @@ let
     qtbase
     qtsvg
     qttools
+    qtspeech
     wrapQtAppsHook
     ;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bibletime";
-  version = "3.1.1";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "bibletime";
     repo = "bibletime";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kYQjkwfWsEijJ/umOylnfvHgv4u16xr3pkr3ALN4O8c=";
+    hash = "sha256-UYR+7yGe3skNsqRbZNpwnOVHvFjmViVvm40hdHZeTXk=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "http://github.com/bibletime/bibletime/commit/378c83d1fec533a04976b055cf11f2707384f269.patch";
+      hash = "sha256-BPqPZqcJSRdCFf/vkqNjD7QvHgtIAeGdtZ+mQtIn71Y=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     docbook_xml_dtd_45
@@ -50,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtsvg
     qttools
+    qtspeech
     sword
   ];
 
