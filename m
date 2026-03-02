From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] perlPackages.LWP: 6.72 -> 6.81
Date: Mon, 02 Mar 2026 09:00:51 +0000
Message-ID: <495754.patch.ab37e4204ca7@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/ab37e4204ca78fcd22345834b8b7234628597c91
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 946cd7225da2..2069a2d3873f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20269,19 +20269,25 @@ with self;
 
   LWP = buildPerlPackage {
     pname = "libwww-perl";
-    version = "6.72";
+    version = "6.81";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/libwww-perl-6.72.tar.gz";
-      hash = "sha256-6bg1T9XiC+IHr+I93VhPzVm/gpmNwHfez2hLodrloF0=";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/libwww-perl-6.81.tar.gz";
+      hash = "sha256-qzBVLxlOi1rjrAiFEy/R1OoExMf+ZVV2W5jwGvcMFzY=";
     };
     propagatedBuildInputs = [
+      ApacheTest
+      EncodeLocale
       FileListing
       HTMLParser
-      HTTPCookies
       HTTPCookieJar
+      HTTPCookies
+      HTTPDate
+      HTTPMessage
       HTTPNegotiate
+      LWPMediaTypes
       NetHTTP
       TryTiny
+      URI
       WWWRobotRules
     ];
     preCheck = ''
@@ -20298,6 +20304,13 @@ with self;
       TestNeeds
       TestRequiresInternet
     ];
+    buildInputs = [
+      HTTPCookieJar
+      HTTPDaemon
+      TestFatal
+      TestNeeds
+      TestRequiresInternet
+    ];
     meta = {
       description = "World-Wide Web library for Perl";
       license = with lib.licenses; [
