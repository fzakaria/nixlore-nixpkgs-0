From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] trafficserver: mark broken due to pcre removal
Date: Sun, 25 Oct 2026 16:50:15 +0000
Message-ID: <578893.patch.f23a801716a8@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893/commits/f23a801716a81a4d791d666303b2c8213a34e40b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trafficserver/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trafficserver/package.nix b/pkgs/by-name/tr/trafficserver/package.nix
index b4e4e4ec8c7f..f359cbd78588 100644
--- a/pkgs/by-name/tr/trafficserver/package.nix
+++ b/pkgs/by-name/tr/trafficserver/package.nix
@@ -9,7 +9,7 @@
   file,
   linuxHeaders,
   openssl,
-  pcre,
+  pcre2,
   perlPackages,
   python3,
   # recommended dependencies
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     openssl
-    pcre
+    pcre2
     perlPackages.perl
   ]
   ++ lib.optional withBrotli brotli
@@ -182,6 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = { inherit (nixosTests) trafficserver; };
 
   meta = {
+    broken = true; # stuck on legacy pcre
     homepage = "https://trafficserver.apache.org";
     changelog = "https://raw.githubusercontent.com/apache/trafficserver/${finalAttrs.version}/CHANGELOG-${finalAttrs.version}";
     description = "Fast, scalable, and extensible HTTP caching proxy server";
