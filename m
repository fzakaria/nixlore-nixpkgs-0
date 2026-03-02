From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] perlPackages.MailSendmail: 0.80 -> 0.82
Date: Mon, 02 Mar 2026 09:01:15 +0000
Message-ID: <495754.patch.ccacb0b78301@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/ccacb0b783017322b87aa772ee6c63d60799b2f7
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4d5c9d04b9fa..43414a6927b3 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20874,10 +20874,10 @@ with self;
 
   MailSendmail = buildPerlPackage {
     pname = "Mail-Sendmail";
-    version = "0.80";
+    version = "0.82";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Mail-Sendmail-0.80.tar.gz";
-      hash = "sha256-W4qYy1zDnYBEGjiqsBCIXd+A5vzY5uAxQ5LLI+fCaOQ=";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Mail-Sendmail-0.82.tar.gz";
+      hash = "sha256-hsBhG+N4iv5ABdBLvAR7OfeLYlPGiZDHp2gO2V6f9RY=";
     };
     # The test suite simply loads the module and attempts to send an email to
     # the module's author, the latter of which is a) more of an integration
@@ -20886,6 +20886,7 @@ with self;
     checkPhase = ''
       perl -I blib/lib -MMail::Sendmail -e 'print "1..1\nok 1\n"'
     '';
+    propagatedBuildInputs = [ SysHostnameLong ];
     meta = {
       description = "Simple platform independent mailer";
       homepage = "https://github.com/neilb/Mail-Sendmail";
