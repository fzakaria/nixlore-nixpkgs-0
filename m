From: =?utf-8?q?Madeleine_Sydney_=C5=9Alaga?= <msyds@deertopia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bepasty: fix dependencies
Date: Mon, 16 Mar 2026 22:39:59 +0000
Message-ID: <500538.patch.2595b5f05925@nixpkgs.nixlore.dev>
In-Reply-To: <500538@nixpkgs.nixlore.dev>
References: <500538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500538/commits/2595b5f0592534492bce3cb61c2c9bf5ba03ffbe
X-GitHub-Login: msyds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, bepasty would fail to build due to Nixpkgs' version of
xstatic-bootstrap escaping bepasty's required bounds.
---
 pkgs/by-name/be/bepasty/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/be/bepasty/package.nix b/pkgs/by-name/be/bepasty/package.nix
index fafc239d3aaf..06628919b1af 100644
--- a/pkgs/by-name/be/bepasty/package.nix
+++ b/pkgs/by-name/be/bepasty/package.nix
@@ -10,6 +10,14 @@ let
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
