From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] python3Packages.dlib: pass custom stdenv to buildPythonApplication with an override
Date: Mon, 05 Jan 2026 20:40:35 +0000
Message-ID: <477273.patch.2063146c1a5d@nixpkgs.nixlore.dev>
In-Reply-To: <477273@nixpkgs.nixlore.dev>
References: <477273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477273/commits/2063146c1a5d23f2abfb32e1fced01b043eb676e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.

(cherry picked from commit 70efa53d2dcfd298697c18a4d286351702e29dcc)
---
 pkgs/development/python-modules/dlib/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dlib/default.nix b/pkgs/development/python-modules/dlib/default.nix
index d8b863ade3f8..5868705f1127 100644
--- a/pkgs/development/python-modules/dlib/default.nix
+++ b/pkgs/development/python-modules/dlib/default.nix
@@ -5,9 +5,8 @@
   more-itertools,
 }:
 
-buildPythonPackage {
+buildPythonPackage.override { inherit (dlib) stdenv; } {
   inherit (dlib)
-    stdenv
     pname
     version
     src
