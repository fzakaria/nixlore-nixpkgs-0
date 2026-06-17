From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.mako: don't add a .dev0 suffix to version
Date: Wed, 17 Jun 2026 20:51:27 +0000
Message-ID: <532778.patch.ca7c1b884ad9@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/ca7c1b884ad9fddd057d47d1402de62d22e5be76
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mako/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mako/default.nix b/pkgs/development/python-modules/mako/default.nix
index a317e542fc80..20da44ffd62a 100644
--- a/pkgs/development/python-modules/mako/default.nix
+++ b/pkgs/development/python-modules/mako/default.nix
@@ -32,6 +32,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-YIMmP8CIGUlgnB8/96lR9yDvEZTES766dSN0vT0JfbM=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail "tag_build = dev" ""
+  '';
+
   build-system = [ setuptools_80 ];
 
   dependencies = [ markupsafe ];
