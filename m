From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.gpiod: don't check metadata
Date: Wed, 17 Jun 2026 20:51:49 +0000
Message-ID: <532778.patch.9f1baceb9164@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/9f1baceb91642eacf72a05beed2d9c1f1ba869c7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpiod/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/gpiod/default.nix b/pkgs/development/python-modules/gpiod/default.nix
index 248dffdcc939..9c2a842abe5d 100644
--- a/pkgs/development/python-modules/gpiod/default.nix
+++ b/pkgs/development/python-modules/gpiod/default.nix
@@ -21,6 +21,9 @@ buildPythonPackage {
   doCheck = false;
   pythonImportsCheck = [ "gpiod" ];
 
+  # the tag component of the version doesn't align
+  dontCheckPythonMetadata = true;
+
   meta = {
     description = "Python bindings for libgpiod";
     homepage = "https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git/about/";
