From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ikiwiki: 3.20200202.3 -> 3.20260201
Date: Sun, 26 Jul 2026 06:47:47 +0000
Message-ID: <545862.patch.21aed5500eb5@nixpkgs.nixlore.dev>
In-Reply-To: <545862@nixpkgs.nixlore.dev>
References: <545862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545862/commits/21aed5500eb5954282ab7e89af851c2b0970a6fd
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ikiwiki/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/ikiwiki/default.nix b/pkgs/applications/misc/ikiwiki/default.nix
index 0a049507662d..9a800180fc43 100644
--- a/pkgs/applications/misc/ikiwiki/default.nix
+++ b/pkgs/applications/misc/ikiwiki/default.nix
@@ -31,11 +31,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ikiwiki";
-  version = "3.20200202.3";
+  version = "3.20260201";
 
   src = fetchurl {
     url = "mirror://debian/pool/main/i/ikiwiki/ikiwiki_${version}.orig.tar.xz";
-    sha256 = "0skrc8r4wh4mjfgw1c94awr5sacfb9nfsbm4frikanc9xsy16ksr";
+    sha256 = "SU+LBc8uJNuN4BsaACNL2U7C7LOEIhMH2R7f1Jjp8I4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -86,12 +86,6 @@ stdenv.mkDerivation rec {
     # A few markdown tests fail, but this is expected when using Text::Markdown
     # instead of Text::Markdown::Discount.
     ./remove-markdown-tests.patch
-
-    (fetchpatch {
-      name = "Catch-up-to-highlight-4.0-API-change";
-      url = "http://source.ikiwiki.branchable.com/?p=source.git;a=patch;h=9ea3f9dfe7c0341f4e002b48728b8139293e19d0";
-      sha256 = "16s4wvsfclx0a5cm2awr69dvw2vsi8lpm0d7kyl5w0kjlmzfc7h9";
-    })
   ];
 
   postPatch = ''
