From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glitchtip: use django-allauth headless-spec optional dependencies
Date: Tue, 26 Aug 2025 13:56:42 +0000
Message-ID: <437118.patch.f27ef634658e@nixpkgs.nixlore.dev>
In-Reply-To: <437118@nixpkgs.nixlore.dev>
References: <437118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437118/commits/f27ef634658e87e7a905b8800250334cd27b35d6
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glitchtip/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index 7d3f484d678e..9233d83bfab1 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -60,9 +60,6 @@ let
       orjson
       psycopg
       pydantic
-      # undocumented on django-allauth side
-      # https://codeberg.org/allauth/django-allauth/issues/4493
-      pyyaml
       sentry-sdk
       symbolic
       user-agents
@@ -71,6 +68,7 @@ let
       whitenoise
     ]
     ++ celery.optional-dependencies.redis
+    ++ django-allauth.optional-dependencies.headless-spec
     ++ django-allauth.optional-dependencies.mfa
     ++ django-allauth.optional-dependencies.socialaccount
     ++ django-redis.optional-dependencies.hiredis
