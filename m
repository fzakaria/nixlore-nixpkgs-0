From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] perlPackages.HTTPDAV: 0.49 -> 0.50
Date: Mon, 02 Mar 2026 09:00:33 +0000
Message-ID: <495754.patch.cc0fb4539311@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/cc0fb453931109cd20bf8ec9b8f6e36669fc468e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7452eed66887..2392e2562fb2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17031,12 +17031,16 @@ with self;
 
   HTTPDAV = buildPerlPackage {
     pname = "HTTP-DAV";
-    version = "0.49";
+    version = "0.50";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CO/COSIMO/HTTP-DAV-0.49.tar.gz";
-      hash = "sha256-MzOd+ewQbeN9hgnP0NPAg8z7sGwWxlG1s4UaVtF6lXw=";
+      url = "mirror://cpan/authors/id/C/CO/COSIMO/HTTP-DAV-0.50.tar.gz";
+      hash = "sha256-qvMVAnwmkEuGxijTIv4tZdWnd9Re+2lqmtCkPGC3mCg=";
     };
-    propagatedBuildInputs = [ XMLDOM ];
+    propagatedBuildInputs = [
+      URI
+      XMLDOM
+      libwwwperl
+    ];
     meta = {
       description = "WebDAV client library";
       license = with lib.licenses; [
