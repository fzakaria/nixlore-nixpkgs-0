From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] glitchtip: 6.2.0 -> 6.2.6
Date: Fri, 14 Aug 2026 00:48:59 +0000
Message-ID: <552485.patch.681803bac877@nixpkgs.nixlore.dev>
In-Reply-To: <552485@nixpkgs.nixlore.dev>
References: <552485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552485/commits/681803bac877fc48a264cceb60caaa8762475186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/glitchtip/glitchtip-backend/-/compare/v6.2.0...6.2.6

Changelog: https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v6.2.1/CHANGELOG
Changelog: https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v6.2.2/CHANGELOG
Changelog: https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v6.2.3/CHANGELOG
Changelog: https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v6.2.4/CHANGELOG
Changelog: https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v6.2.5/CHANGELOG
Changelog: https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v6.2.6/CHANGELOG
---
 pkgs/by-name/gl/glitchtip/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index 4fb6a9d894cd..1d5fc8812991 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -28,7 +28,7 @@ let
       boto3
       cxxfilt
       django
-      django-allauth
+      django-allauth-async
       django-anymail
       django-async-backend
       django-cors-headers
@@ -61,9 +61,9 @@ let
       uwsgi-chunked
       whitenoise
     ]
-    ++ django-allauth.optional-dependencies.headless-spec
-    ++ django-allauth.optional-dependencies.mfa
-    ++ django-allauth.optional-dependencies.socialaccount
+    ++ django-allauth-async.optional-dependencies.headless-spec
+    ++ django-allauth-async.optional-dependencies.mfa
+    ++ django-allauth-async.optional-dependencies.socialaccount
     ++ django-storages.optional-dependencies.boto3
     ++ django-storages.optional-dependencies.azure
     ++ django-storages.optional-dependencies.google
@@ -71,8 +71,6 @@ let
     ++ granian.optional-dependencies.reload
     ++ granian.optional-dependencies.uvloop
     ++ mcp.optional-dependencies.cli
-    ++ psycopg.optional-dependencies.c
-    ++ psycopg.optional-dependencies.pool
     ++ pydantic.optional-dependencies.email;
 
   frontend = callPackage ./frontend.nix { };
@@ -80,14 +78,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glitchtip";
-  version = "6.2.0";
+  version = "6.2.6";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "glitchtip-backend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E1YwJwfL5+Q68xRfnoi2Sg+vAZxGQa0IKfOSVuLVnK0=";
+    hash = "sha256-RGYD6HAFZZTSNJWd8n7/gMy9FkjZno9LO1jGxav5d9M=";
   };
 
   postPatch = ''
