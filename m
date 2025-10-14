From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certbot: 4.1.1 -> 5.1.0
Date: Tue, 14 Oct 2025 19:04:22 +0000
Message-ID: <452033.patch.6560b2f6cc19@nixpkgs.nixlore.dev>
In-Reply-To: <452033@nixpkgs.nixlore.dev>
References: <452033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452033/commits/6560b2f6cc19d13ba975963c9fb6b53ad95ec177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/certbot/certbot/compare/v4.1.1...v5.1.0

Changelog: https://github.com/certbot/certbot/blob/v5.1.0/certbot/CHANGELOG.md
---
 pkgs/development/python-modules/acme/default.nix    | 2 --
 pkgs/development/python-modules/certbot/default.nix | 7 ++-----
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/acme/default.nix b/pkgs/development/python-modules/acme/default.nix
index 0e0a06cf031f..cf693f17b4d9 100644
--- a/pkgs/development/python-modules/acme/default.nix
+++ b/pkgs/development/python-modules/acme/default.nix
@@ -5,7 +5,6 @@
   pyopenssl,
   pyrfc3339,
   josepy,
-  pytz,
   requests,
   setuptools,
 }:
@@ -25,7 +24,6 @@ buildPythonPackage rec {
     cryptography
     pyopenssl
     pyrfc3339
-    pytz
     requests
     josepy
   ];
diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
index 6c3a4a19fcb3..e589e174cba8 100644
--- a/pkgs/development/python-modules/certbot/default.nix
+++ b/pkgs/development/python-modules/certbot/default.nix
@@ -12,7 +12,6 @@
   josepy,
   parsedatetime,
   pyrfc3339,
-  pytz,
   setuptools,
   dialog,
   gnureadline,
@@ -23,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "certbot";
-  version = "4.1.1";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "certbot";
     repo = "certbot";
     tag = "v${version}";
-    hash = "sha256-nlNjBbXd4ujzVx10+UwqbXliuLVVf+UHR8Dl5CQzsZo=";
+    hash = "sha256-jKhdclLBeWv6IxIZQtD8VWbSQ3SDZePA/kTxjiBXJ4o=";
   };
 
   postPatch = "cd certbot"; # using sourceRoot would interfere with patches
@@ -46,8 +45,6 @@ buildPythonPackage rec {
     josepy
     parsedatetime
     pyrfc3339
-    pytz
-    setuptools # for pkg_resources
   ];
 
   buildInputs = [
