From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] paperless-ngx: Pin django-allauth version
Date: Tue, 15 Jul 2025 08:20:02 +0000
Message-ID: <425325.patch.dcc647d18125@nixpkgs.nixlore.dev>
In-Reply-To: <425325@nixpkgs.nixlore.dev>
References: <425325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425325/commits/dcc647d18125390076f7ac612f2813fdcc04b22a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30b46a50bc1bbb66984cbb4961a6ddcb1c1026a0)
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 41445394d5b8..7d3935fa04e6 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -169,7 +169,17 @@ python.pkgs.buildPythonApplication rec {
       concurrent-log-handler
       dateparser
       django_5
-      django-allauth
+      # django-allauth version 65.9.X not yet supported
+      # See https://github.com/paperless-ngx/paperless-ngx/issues/10336
+      (django-allauth.overrideAttrs (
+        new: prev: rec {
+          version = "65.7.0";
+          src = prev.src.override {
+            tag = version;
+            hash = "sha256-1HmEJ5E4Vp/CoyzUegqQXpzKUuz3dLx2EEv7dk8fq8w=";
+          };
+        }
+      ))
       django-auditlog
       django-celery-results
       django-compression-middleware
