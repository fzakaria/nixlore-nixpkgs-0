From: "Lucas Chiesa" <lucas.chiesa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.django-vpg: fix build with system aws-lc
Date: Mon, 09 Nov 2026 21:59:58 +0000
Message-ID: <585728.patch.42d69d432b95@nixpkgs.nixlore.dev>
In-Reply-To: <585728@nixpkgs.nixlore.dev>
References: <585728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585728/commits/42d69d432b95bb457abb25b2bdd8f2ff357db159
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
