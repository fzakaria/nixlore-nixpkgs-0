From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] perlPackages.MailDMARC: 1.20230215 -> 1.20260301
Date: Mon, 02 Mar 2026 09:01:12 +0000
Message-ID: <495754.patch.3c68cfe1da0f@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/3c68cfe1da0f7a1654964660201fe9c7d657e042
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index daf097cc9edf..8f127cc95320 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20624,16 +20624,20 @@ with self;
     };
   };
 
-  MailDMARC = buildPerlPackage {
+  MailDMARC = buildPerlModule {
     pname = "Mail-DMARC";
-    version = "1.20230215";
+    version = "1.20260301";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DMARC-1.20230215.tar.gz";
-      hash = "sha256-V9z1R1nLkkSOVukUE0D2E0QnTFjZ3WWqkKqczw5+uQM=";
+      url = "mirror://cpan/authors/id/M/MS/MSIMERSON/Mail-DMARC-1.20260301.tar.gz";
+      hash = "sha256-/H95KSDpP4NIaNL3AL/VoSNFyiBwRTBSj0PDQ28HB1M=";
     };
     buildInputs = [
-      ExtUtilsMakeMaker
       FileShareDirInstall
+      ModuleBuild
+      NetDNSResolverMock
+      TestException
+      TestFileShareDir
+      TestOutput
     ];
     doCheck = false; # uses actual DNS at runtime
     checkInputs = [
@@ -20650,11 +20654,8 @@ with self;
       DBIxSimple
       EmailMIME
       EmailSender
-      Encode
+      EmailSimple
       FileShareDir
-      GetoptLong
-      IOCompress
-      IO
       IOSocketSSL
       NetDNS
       NetIDNEncode
@@ -20662,7 +20663,7 @@ with self;
       NetSSLeay
       RegexpCommon
       Socket6
-      SysSyslog
+      TestFileShareDir
       URI
       XMLLibXML
     ];
