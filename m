From: =?utf-8?q?Madeleine_Sydney_=C5=9Alaga?= <msyds@deertopia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bepasty: fix dependencies
Date: Mon, 16 Mar 2026 20:38:16 +0000
Message-ID: <500508.patch.c0f11db39530@nixpkgs.nixlore.dev>
In-Reply-To: <500508@nixpkgs.nixlore.dev>
References: <500508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500508/commits/c0f11db39530de9cc88874f1bab2bb239f92144e
X-GitHub-Login: msyds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, bepasty would fail to build due to Nixpkgs' version of
xstatic-bootstrap escaping bepasty's required bounds.
---
 pkgs/by-name/be/bepasty/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/be/bepasty/package.nix b/pkgs/by-name/be/bepasty/package.nix
index fafc239d3aaf..64cfe4ad6e34 100644
--- a/pkgs/by-name/be/bepasty/package.nix
+++ b/pkgs/by-name/be/bepasty/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchPypi,
+  fetchzip,
 }:
 
 let
@@ -10,6 +11,14 @@ let
   bepastyPython = python3.override {
     self = bepastyPython;
     packageOverrides = self: super: {
+      xstatic-bootstrap = super.xstatic-bootstrap.overridePythonAttrs (oldAttrs: rec {
+        version = "4.5.3.1";
+        src = oldAttrs.src.override {
+          pname = "XStatic-Bootstrap";
+          inherit version;
+          hash = "sha256-z2fSBUN7MlCKiLaafnxbviylqK5xCXORpqb1EOv9KCA=";
+        };
+      });
       xstatic-font-awesome = super.xstatic-font-awesome.overridePythonAttrs (oldAttrs: rec {
         version = "4.7.0.0";
         src = oldAttrs.src.override {
