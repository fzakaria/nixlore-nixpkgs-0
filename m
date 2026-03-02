From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] perlPackages.MailTransport: 3.005 -> 4.01
Date: Mon, 02 Mar 2026 09:01:17 +0000
Message-ID: <495754.patch.f1389a137f03@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/f1389a137f0365a75e1ade27200aac4747580fbe
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 234c96f7f093..36f3c13c7d67 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20951,12 +20951,17 @@ with self;
 
   MailTransport = buildPerlPackage {
     pname = "Mail-Transport";
-    version = "3.005";
+    version = "4.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Transport-3.005.tar.gz";
-      hash = "sha256-0Ny5P3BcEoXYCONN59htvijR7WaqKn3oMPZlH8NRlqM=";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Transport-4.01.tar.gz";
+      hash = "sha256-T4UUkIlvPcZdnlCMraIqmTnMRdutsVl2EqQGph52JNI=";
     };
-    propagatedBuildInputs = [ MailMessage ];
+    propagatedBuildInputs = [
+      LogReport
+      MailMessage
+      StringPrint
+    ];
+    buildInputs = [ TestPod ];
     meta = {
       description = "Email message exchange";
       homepage = "http://perl.overmeer.net/CPAN";
