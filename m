From: "Lucas Chiesa" <lucas.chiesa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-vpg: fix build with system aws-lc
Date: Mon, 09 Nov 2026 21:59:40 +0000
Message-ID: <585727.patch.a5af528f81a2@nixpkgs.nixlore.dev>
In-Reply-To: <585727@nixpkgs.nixlore.dev>
References: <585727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585727/commits/a5af528f81a271562b7ba296709964bb5bdab8b7
X-GitHub-Login: tulku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/django-vpg/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-vpg/default.nix b/pkgs/development/python-modules/django-vpg/default.nix
index f685765259e2..dcaa40486f81 100644
--- a/pkgs/development/python-modules/django-vpg/default.nix
+++ b/pkgs/development/python-modules/django-vpg/default.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  aws-lc,
   buildPythonPackage,
   django,
   django-async-backend,
   fetchFromGitLab,
+  pkg-config,
   postgresql,
   postgresqlTestHook,
   psycopg,
@@ -31,10 +33,13 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [ aws-lc ];
+
   dependencies = [
     django
     psycopg
