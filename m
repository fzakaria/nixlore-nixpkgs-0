From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginx: explicitly add libxcrypt as buildinput
Date: Wed, 28 Oct 2026 16:59:12 +0000
Message-ID: <580128.patch.218990a1b20f@nixpkgs.nixlore.dev>
In-Reply-To: <580128@nixpkgs.nixlore.dev>
References: <580128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580128/commits/218990a1b20f7a67b4e8eddb3dba173723805d61
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `nginx` being unable to hash passwords, when built without `perl`,
as `libxcrypt` was added to `nginx` only as propagatedBuildInput from `perl`

RESOLVES #57979
---
 pkgs/servers/http/nginx/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 70a837492cd8..058380dddb4e 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -8,6 +8,7 @@ outer@{
   pcre2,
   libxml2,
   libxslt,
+  libxcrypt,
   nginx-doc,
 
   nixosTests,
@@ -115,13 +116,13 @@ mkDerivation {
     pcre2
     libxml2
     libxslt
+    libxcrypt
   ]
   ++ buildInputs
   ++ mapModules "buildInputs"
   ++ lib.optional withGeoIP geoip
   ++ lib.optional withImageFilter gd
   ++ lib.optional withPerl perl;
-
   dontAddStaticConfigureFlags = true;
 
   configureFlags = [
