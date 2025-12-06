From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inspircd: 4.8.0 -> 4.9.0
Date: Sat, 06 Dec 2025 13:59:50 +0000
Message-ID: <468431.patch.4b4f36886619@nixpkgs.nixlore.dev>
In-Reply-To: <468431@nixpkgs.nixlore.dev>
References: <468431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468431/commits/4b4f3688661906474958543f97b5cbdbde066912
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.inspircd.org/4/change-log/#inspircd-490

regex_tre has been added back.

Partially reverts commit 0f56042556eef90c0ffcde1a36974d2a7085bd98.
---
 pkgs/by-name/in/inspircd/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inspircd/package.nix b/pkgs/by-name/in/inspircd/package.nix
index 1980e8707107..c2af1cea3d37 100644
--- a/pkgs/by-name/in/inspircd/package.nix
+++ b/pkgs/by-name/in/inspircd/package.nix
@@ -56,6 +56,7 @@ let
       "pgsql"
       "regex_pcre2"
       "regex_re2"
+      "regex_tre"
       "sqlite3"
       "ssl_gnutls"
     ]
@@ -82,6 +83,7 @@ in
   gnutls,
   libmaxminddb,
   openssl,
+  tre,
   yyjson,
   # For a full list of module names, see https://docs.inspircd.org/packaging/
   extraModules ? compatibleModules lib stdenv,
@@ -117,6 +119,7 @@ let
     sslrehashsignal = [ ];
     # depends on used libc++
     regex_stdlib = [ ];
+    regex_tre = [ tre ];
     # GPLv2 incompatible
     geo_maxmind = [ libmaxminddb ];
     ssl_openssl = [ openssl ];
@@ -148,13 +151,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "inspircd";
-  version = "4.8.0";
+  version = "4.9.0";
 
   src = fetchFromGitHub {
     owner = "inspircd";
     repo = "inspircd";
     rev = "v${version}";
-    sha256 = "sha256-fMfsNbkp9M8KiuhwOEFmPjowZ4JLP4IpX6LRO9aLHzY=";
+    sha256 = "sha256-DoXf0F7tjfQZRFMrVECrlRlJLt7PymjwHSg9+4RLH00=";
   };
 
   outputs = [
