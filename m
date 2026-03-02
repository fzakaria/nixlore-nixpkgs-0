From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] perlPackages.LWPProtocolHttps: 6.11 -> 6.15
Date: Mon, 02 Mar 2026 09:00:52 +0000
Message-ID: <495754.patch.178b452ebd67@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/178b452ebd67c97c25b55d846c929214edb051d1
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2069a2d3873f..02e9f7f0c89c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20375,22 +20375,27 @@ with self;
 
   LWPProtocolHttps = buildPerlPackage {
     pname = "LWP-Protocol-https";
-    version = "6.11";
+    version = "6.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/LWP-Protocol-https-6.11.tar.gz";
-      hash = "sha256-ATLdvwNmFWXKhQUPKlCU+5Jjy7w8yxpNnEGsm7CDuRc=";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/LWP-Protocol-https-6.15.tar.gz";
+      hash = "sha256-RO7C2hR7oFEQkIcbDKgvaXlDdrwx6MdtEECWG6V/Wbg=";
     };
     patches = [ ../development/perl-modules/lwp-protocol-https-cert-file.patch ];
     propagatedBuildInputs = [
       IOSocketSSL
-      LWP
+      NetHTTP
+      NetHTTPSNB
+      libwwwperl
     ];
     preCheck = ''
       export NO_NETWORK_TESTING=1
     '';
     buildInputs = [
-      TestRequiresInternet
+      IOSocketSSL
       TestNeeds
+      TestRequiresInternet
+      TryTiny
+      libwwwperl
     ];
     meta = {
       description = "Provide https support for LWP::UserAgent";
