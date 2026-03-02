From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] perlPackages.MailBox: 3.010 -> 4.01
Date: Mon, 02 Mar 2026 09:01:10 +0000
Message-ID: <495754.patch.029d6c18cb0e@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/029d6c18cb0ed41249ca3c3c7a4b1a76228092d6
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dependencies:
perlPackages.ObjectRealizeLater: init at 4.00
---
 pkgs/top-level/perl-packages.nix | 33 ++++++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f793ca1a46b4..f17b8268af34 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20693,11 +20693,11 @@ with self;
   };
 
   MailBox = buildPerlPackage {
-    version = "3.010";
+    version = "4.01";
     pname = "Mail-Box";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Box-3.010.tar.gz";
-      hash = "sha256-rhlPolDFRcm5FT4/tRA8qyn3nPKs1On9dc7FMiAalWQ=";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Box-4.01.tar.gz";
+      hash = "sha256-rWaAfdgwNxJ4x/wx89+QSMFs6dAUMNX7RBT+rgXx/g0=";
     };
 
     doCheck = false;
@@ -20705,9 +20705,15 @@ with self;
     propagatedBuildInputs = [
       DevelGlobalDestruction
       FileRemove
-      Later
+      IOStringy
+      LogReport
+      MailMessage
       MailTransport
+      ObjectRealizeLater
+      StringPrint
+      TimeDate
     ];
+    buildInputs = [ TestPod ];
     meta = {
       description = "Manage a mailbox, a folder with messages";
       license = with lib.licenses; [
@@ -40447,4 +40453,23 @@ with self;
       ];
     };
   };
+
+  ObjectRealizeLater = buildPerlPackage {
+    pname = "Object-Realize-Later";
+    version = "4.00";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Object-Realize-Later-4.00.tar.gz";
+      hash = "sha256-xHU9WjXxR+7eCc29Xm1ifd472qq/6eVvLP9yty0Zl5s=";
+    };
+    buildInputs = [ TestPod ];
+    propagatedBuildInputs = [ LogReport ];
+    meta = {
+      description = "Delayed realization of objects";
+      homepage = "http://perl.overmeer.net/CPAN/";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
 }
