From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] perlPackages.HTTPCookies: 6.10 -> 6.11
Date: Mon, 02 Mar 2026 09:00:32 +0000
Message-ID: <495754.patch.f08fe6dc07e1@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/f08fe6dc07e1e22a379ce695d3443777e93cb6a0
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b10b82510170..7452eed66887 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16891,12 +16891,19 @@ with self;
 
   HTTPCookies = buildPerlPackage {
     pname = "HTTP-Cookies";
-    version = "6.10";
+    version = "6.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Cookies-6.10.tar.gz";
-      hash = "sha256-4282Yzxc5rXkuHb/z3R4fMXv4HNt1/SHvdc8FPC9cAc=";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Cookies-6.11.tar.gz";
+      hash = "sha256-jJpUGko59sDH49C3ALBd/bgwvUkKGxlCp97dG1DZqMg=";
     };
-    propagatedBuildInputs = [ HTTPMessage ];
+    propagatedBuildInputs = [
+      HTTPDate
+      HTTPMessage
+    ];
+    buildInputs = [
+      HTTPMessage
+      URI
+    ];
     meta = {
       description = "HTTP cookie jars";
       homepage = "https://github.com/libwww-perl/HTTP-Cookies";
