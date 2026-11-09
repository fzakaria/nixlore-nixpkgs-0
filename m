From: "Lucas Chiesa" <lucas.chiesa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.django-vcache: fix build with system aws-lc
Date: Mon, 09 Nov 2026 21:59:57 +0000
Message-ID: <585728.patch.d7c0318ed1d4@nixpkgs.nixlore.dev>
In-Reply-To: <585728@nixpkgs.nixlore.dev>
References: <585728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585728/commits/d7c0318ed1d4cf01afb109738526ec535fb18c9f
X-GitHub-Login: tulku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/django-vcache/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-vcache/default.nix b/pkgs/development/python-modules/django-vcache/default.nix
index 2761198db3fc..d572ec520e44 100644
--- a/pkgs/development/python-modules/django-vcache/default.nix
+++ b/pkgs/development/python-modules/django-vcache/default.nix
@@ -1,10 +1,12 @@
 {
   lib,
+  aws-lc,
   buildPythonPackage,
   django,
   fetchFromGitLab,
   hatchling,
   ormsgpack,
+  pkg-config,
   pythonOlder,
   pyzstd,
   rustPlatform,
@@ -36,10 +38,13 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optional (pythonOlder "3.14") pyzstd;
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [ aws-lc ];
+
   pythonImportsCheck = [ "django_vcache" ];
 
   # requires valkey sentinel cluster
