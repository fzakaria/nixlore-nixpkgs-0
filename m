From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.{LWP,libwwwperl}: unify
Date: Sun, 22 Nov 2026 21:54:58 +0000
Message-ID: <591871.patch.a72791b0e11e@nixpkgs.nixlore.dev>
In-Reply-To: <591871@nixpkgs.nixlore.dev>
References: <591871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591871/commits/a72791b0e11e55764d3e8433420f7586ab933d38
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LWP and libwwwperl are actually the same package with a slightly different build recipe.
Unify these by pointing one to the other and removing the less polished build recipe.
---
 pkgs/top-level/perl-packages.nix | 38 +-------------------------------
 1 file changed, 1 insertion(+), 37 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 945e4a345b5e..21d070d87632 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19052,43 +19052,7 @@ with self;
     };
   };
 
-  libwwwperl = buildPerlPackage {
-    pname = "libwww-perl";
-    version = "6.83";
-    src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/libwww-perl-6.83.tar.gz";
-      hash = "sha256-518PqdPG8Nr1pacvqfixycDSPjqEqFIsy0+DUjK5VQU=";
-    };
-    buildInputs = [
-      HTTPDaemon
-      TestFatal
-      TestNeeds
-      TestRequiresInternet
-    ];
-    propagatedBuildInputs = [
-      EncodeLocale
-      FileListing
-      HTMLParser
-      HTTPCookieJar
-      HTTPCookies
-      HTTPDate
-      HTTPMessage
-      HTTPNegotiate
-      LWPMediaTypes
-      NetHTTP
-      TryTiny
-      URI
-      WWWRobotRules
-    ];
-    meta = {
-      homepage = "https://github.com/libwww-perl/libwww-perl";
-      description = "World-Wide Web library for Perl";
-      license = with lib.licenses; [
-        artistic1
-        gpl1Plus
-      ];
-    };
-  };
+  libwwwperl = LWP;
 
   libxml_perl = buildPerlPackage {
     pname = "libxml-perl";
