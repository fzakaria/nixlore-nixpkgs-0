From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-resolver_6: 6.0.17 -> 6.1.0
Date: Thu, 08 Jan 2026 14:09:44 +0000
Message-ID: <478078.patch.6a0b4e9a2791@nixpkgs.nixlore.dev>
In-Reply-To: <478078@nixpkgs.nixlore.dev>
References: <478078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478078/commits/6a0b4e9a27919a8d3c2c357505dcf8f43e61ee3e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.nic.cz/knot/knot-resolver/-/releases/v6.1.0
---
 pkgs/by-name/kn/knot-resolver_6/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index 6c571faaee84..0054e53d6dc8 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -34,11 +34,11 @@ let
   # TODO: we could cut the `let` short here, but it would de-indent everything.
   unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "knot-resolver_6";
-    version = "6.0.17";
+    version = "6.1.0";
 
     src = fetchurl {
       url = "https://secure.nic.cz/files/knot-resolver/knot-resolver-${finalAttrs.version}.tar.xz";
-      hash = "sha256-E9RJbvh66y+9OwBX4iEdRYUgUkHlCaDNQ0Hb5ejLXBw=";
+      hash = "sha256-eSHfdQcobZBXS79a5mSopTeAXOQLX6ixX10NM+LEONA=";
     };
 
     outputs = [
@@ -48,12 +48,6 @@ let
     ];
 
     patches = [
-      (fetchpatch {
-        name = "test-cache-aarch64-darwin.patch";
-        url = "https://gitlab.nic.cz/knot/knot-resolver/-/commit/d155d0dbe408a3327b39f70e122aea6fb2b86684.diff";
-        excludes = [ "NEWS" ];
-        hash = "sha256-3w33v8UfhGdA50BlkfHpQLFxg+5ELk0lp7RzgvkSzK8=";
-      })
       # Install-time paths sometimes differ from run-time paths in nixpkgs.
       ./paths.patch
     ];
