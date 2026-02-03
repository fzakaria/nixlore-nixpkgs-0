From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpd: make dependency on lynx optional
Date: Tue, 03 Feb 2026 10:37:28 +0000
Message-ID: <486522.patch.99c9e16523e4@nixpkgs.nixlore.dev>
In-Reply-To: <486522@nixpkgs.nixlore.dev>
References: <486522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486522/commits/99c9e16523e4cbde1e49b6bea9c706da0bb05f43
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-httpd/2.4.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 829c39b33a6d..c16ebc0185a3 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -10,6 +10,7 @@
   pcre2,
   libiconv,
   lynx,
+  withLynx ? false,
   which,
   libxcrypt,
   buildPackages,
@@ -82,7 +83,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     sed -i config.layout -e "s|installbuilddir:.*|installbuilddir: $dev/share/build|"
     sed -i configure -e 's|perlbin=.*|perlbin="/usr/bin/env perl"|'
-    sed -i support/apachectl.in -e 's|@LYNX_PATH@|${lynx}/bin/lynx|'
+    ${lib.optionalString withLynx "sed -i support/apachectl.in -e 's|@LYNX_PATH@|${lynx}/bin/lynx|'"}
   '';
 
   # Required for ‘pthread_cancel’.
