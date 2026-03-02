From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] perlPackages.MailMessage: 3.013 -> 4.04
Date: Mon, 02 Mar 2026 09:01:13 +0000
Message-ID: <495754.patch.268df5f1a37e@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/268df5f1a37e00d0fc217020f7a46eb40e4f21ec
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dependencies:
perlPackages.HashCase: init at 1.07
---
 pkgs/top-level/perl-packages.nix | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8f127cc95320..0f527e52b3dd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20751,18 +20751,23 @@ with self;
 
   MailMessage = buildPerlPackage {
     pname = "Mail-Message";
-    version = "3.013";
+    version = "4.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Message-3.013.tar.gz";
-      hash = "sha256-yK1YiNsBWkUOti7Cqj6mbcLdwRtwpdtsjKGn+fgg6B8=";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Message-4.04.tar.gz";
+      hash = "sha256-mRXbF8Pg3rT/TJBl3C6vHTgzCWk3oNRuVz9vKnYVjFQ=";
     };
     propagatedBuildInputs = [
+      HashCase
       IOStringy
+      LogReport
       MIMETypes
       MailTools
+      StringPrint
+      TimeDate
       URI
       UserIdentity
     ];
+    buildInputs = [ TestPod ];
     meta = {
       description = "Processing MIME messages";
       homepage = "http://perl.overmeer.net/CPAN";
@@ -40475,4 +40480,22 @@ with self;
       ];
     };
   };
+
+  HashCase = buildPerlPackage {
+    pname = "Hash-Case";
+    version = "1.07";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Hash-Case-1.07.tar.gz";
+      hash = "sha256-9ZHbn5qDVcZ/upSuJ+BuYzm4AMp4xSUNdcdojAvDOWk=";
+    };
+    buildInputs = [ TestPod ];
+    meta = {
+      description = "Play trics with HASH keys";
+      homepage = "http://perl.overmeer.net/CPAN/";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
 }
