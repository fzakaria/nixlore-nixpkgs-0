From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flet: mark broken
Date: Sun, 08 Feb 2026 01:57:29 +0000
Message-ID: <488170.patch.df212ee5d153@nixpkgs.nixlore.dev>
In-Reply-To: <488170@nixpkgs.nixlore.dev>
References: <488170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488170/commits/df212ee5d153f4b94ec27dc300ab34e837d1bb72
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build with

    pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'

but adding setuptools to the build-system and updating the dependencies
is not sufficient to make it build.
---
 pkgs/development/python-modules/flet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index c7e2775fe153..523d944e4184 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -74,6 +74,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "flet" ];
 
   meta = {
+    broken = true;
     description = "Framework that enables you to easily build realtime web, mobile, and desktop apps in Python";
     homepage = "https://flet.dev/";
     changelog = "https://github.com/flet-dev/flet/releases/tag/v${version}";
