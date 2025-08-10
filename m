From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibletime: 3.0.3 -> 3.1.1
Date: Sun, 10 Aug 2025 12:27:45 +0000
Message-ID: <432515.patch.edb9d5d49d84@nixpkgs.nixlore.dev>
In-Reply-To: <432515@nixpkgs.nixlore.dev>
References: <432515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432515/commits/edb9d5d49d841bc9f8033d93de6c01a4799945f2
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibletime/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bibletime/package.nix b/pkgs/by-name/bi/bibletime/package.nix
index 3633f9915698..c429d45273ce 100644
--- a/pkgs/by-name/bi/bibletime/package.nix
+++ b/pkgs/by-name/bi/bibletime/package.nix
@@ -6,15 +6,17 @@
   docbook_xml_dtd_45,
   docbook_xsl_ns,
   fetchFromGitHub,
+  gettext,
+  libxslt,
   perlPackages,
   pkg-config,
-  qt5,
+  qt6,
   stdenv,
   sword,
 }:
 
 let
-  inherit (qt5)
+  inherit (qt6)
     qtbase
     qtsvg
     qttools
@@ -23,18 +25,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bibletime";
-  version = "3.0.3";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "bibletime";
     repo = "bibletime";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4O8F5/EyoJFJBEWOAs9lzN3TKuu/CEdKfPaOF8gNqps=";
+    hash = "sha256-kYQjkwfWsEijJ/umOylnfvHgv4u16xr3pkr3ALN4O8c=";
   };
 
   nativeBuildInputs = [
     cmake
     docbook_xml_dtd_45
+    gettext
+    libxslt
     pkg-config
     wrapQtAppsHook
     perlPackages.Po4a
