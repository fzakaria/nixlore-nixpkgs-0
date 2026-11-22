From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.libwwwperl: drop
Date: Sun, 22 Nov 2026 21:54:59 +0000
Message-ID: <591871.patch.1d036449ace7@nixpkgs.nixlore.dev>
In-Reply-To: <591871@nixpkgs.nixlore.dev>
References: <591871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591871/commits/1d036449ace77c9ae567de760ace490b4bfc41a8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biber-ms/package.nix | 1 -
 pkgs/top-level/perl-packages.nix     | 7 +++----
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bi/biber-ms/package.nix b/pkgs/by-name/bi/biber-ms/package.nix
index b04a1493945a..9e7313e61e2b 100644
--- a/pkgs/by-name/bi/biber-ms/package.nix
+++ b/pkgs/by-name/bi/biber-ms/package.nix
@@ -53,7 +53,6 @@ perlPackages.buildPerlModule {
     IPCRun3
     LWPProtocolHttps
     LWP # LWPUserAgent
-    libwwwperl
     LinguaTranslit
     ListAllUtils
     ListMoreUtils
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 21d070d87632..36fc092cf520 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14655,7 +14655,7 @@ with self;
       TryTiny
       WebScraper
       XMLLibXML
-      libwwwperl
+      LWP
     ];
     meta = {
       homepage = "https://finance-quote.sourceforge.net/";
@@ -19052,8 +19052,6 @@ with self;
     };
   };
 
-  libwwwperl = LWP;
-
   libxml_perl = buildPerlPackage {
     pname = "libxml-perl";
     version = "0.08";
@@ -39793,7 +39791,7 @@ with self;
       URI
       XMLXPathEngine
       YAML
-      libwwwperl
+      LWP
     ];
     meta = {
       homepage = "https://github.com/miyagawa/web-scraper";
@@ -40049,6 +40047,7 @@ with self;
   IOstringy = self.IOStringy;
   libintl_perl = self.libintl-perl;
   libintlperl = self.libintl-perl;
+  libwwwperl = self.LWP; # Accidental duplicate of the identical package was introduced under a different name
   LWPProtocolconnect = self.LWPProtocolConnect;
   LWPProtocolhttps = self.LWPProtocolHttps;
   LWPUserAgent = self.LWP;
