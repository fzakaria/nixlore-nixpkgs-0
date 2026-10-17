From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pretix: use django-oauth-toolkit_2
Date: Sat, 17 Oct 2026 11:30:50 +0000
Message-ID: <575217.patch.51be77d0c4dc@nixpkgs.nixlore.dev>
In-Reply-To: <575217@nixpkgs.nixlore.dev>
References: <575217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575217/commits/51be77d0c4dc4237dfe946ddceaaf3876fed5f75
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 75f87f9ffc0a..75d78d10403a 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -20,21 +20,7 @@ let
       chardet = super.chardet_5;
       django = super.django_5;
       djangorestframework = super.djangorestframework_3_17;
-
-      django-oauth-toolkit = super.django-oauth-toolkit.overridePythonAttrs (oldAttrs: rec {
-        version = "2.3.0";
-        src = fetchFromGitHub {
-          inherit (oldAttrs.src) owner repo;
-          tag = "v${version}";
-          hash = "sha256-oGg5MD9p4PSUVkt5pGLwjAF4SHHf4Aqr+/3FsuFaybY=";
-        };
-        disabledTests = [
-          # error message mismatch
-          "test_validation_failed_message"
-          # fails dns resolution
-          "test_response_when_auth_server_response_return_404"
-        ];
-      });
+      django-oauth-toolkit = super.django-oauth-toolkit_2;
 
       stripe = super.stripe.overridePythonAttrs rec {
         version = "7.9.0";
