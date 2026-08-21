From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] froide: pin working django-oauth-toolkit version
Date: Fri, 21 Aug 2026 15:34:09 +0000
Message-ID: <555105.patch.236411a29f1d@nixpkgs.nixlore.dev>
In-Reply-To: <555105@nixpkgs.nixlore.dev>
References: <555105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555105/commits/236411a29f1dee87655ee7af18c2144906eabcd6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/froide/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
index 29ac289460c0..16d5dab0e313 100644
--- a/pkgs/by-name/fr/froide/package.nix
+++ b/pkgs/by-name/fr/froide/package.nix
@@ -21,6 +21,15 @@ let
     packageOverrides = self: super: {
       django_5 = super.django_5.override { withGdal = true; };
       django = super.django_5;
+
+      django-oauth-toolkit = super.django-oauth-toolkit.overrideAttrs (old: {
+        version = "3.3.0";
+
+        src = old.src.override {
+          hash = "sha256-eRQzAFUvSgoDiP7LW/+hMrNxHuXVxY+wc/E3VU/zeXo=";
+        };
+      });
+
       # custom python module part of froide
       dogtail = super.buildPythonPackage {
         pname = "dogtail";
