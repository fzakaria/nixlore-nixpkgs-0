From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] froide-govplan: inherit python from froide
Date: Sat, 06 Dec 2025 18:08:07 +0000
Message-ID: <468487.patch.5a2a9a532f60@nixpkgs.nixlore.dev>
In-Reply-To: <468487@nixpkgs.nixlore.dev>
References: <468487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468487/commits/5a2a9a532f601becee1da7d610c3fa15ff7bb2d3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/froide-govplan/package.nix | 7 +------
 pkgs/by-name/fr/froide/package.nix         | 4 ++++
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fr/froide-govplan/package.nix b/pkgs/by-name/fr/froide-govplan/package.nix
index 4a2a802fd4d2..d4cb32d884b1 100644
--- a/pkgs/by-name/fr/froide-govplan/package.nix
+++ b/pkgs/by-name/fr/froide-govplan/package.nix
@@ -12,12 +12,7 @@
   gettext,
 }:
 let
-  python = python3Packages.python.override {
-    packageOverrides = self: super: {
-      django_5 = super.django_5.override { withGdal = true; };
-      django = super.django_5;
-    };
-  };
+  inherit (froide) python;
 in
 python.pkgs.buildPythonApplication rec {
   pname = "froide-govplan";
diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
index d80d15e03bd2..33102d00db7e 100644
--- a/pkgs/by-name/fr/froide/package.nix
+++ b/pkgs/by-name/fr/froide/package.nix
@@ -191,6 +191,10 @@ python.pkgs.buildPythonApplication rec {
   # Playwright tests not supported on RiscV yet
   doCheck = lib.meta.availableOn stdenv.hostPlatform playwright-driver.browsers;
 
+  passthru = {
+    inherit python;
+  };
+
   meta = {
     description = "Freedom of Information Portal";
     homepage = "https://github.com/okfde/froide";
