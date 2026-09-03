From: "Clover Ison" <clover@isons.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] meta/categories: initialize categories meta field
Date: Thu, 03 Sep 2026 21:03:20 +0000
Message-ID: <559645.patch.834d567503d1@nixpkgs.nixlore.dev>
In-Reply-To: <559645@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645/commits/834d567503d1acdcc22ec351c21a4fbf868fcd53
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 724e8b8ccac4..fb0c916e5827 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -256,6 +256,7 @@ let
         both
         not
         derivation
+        enum
         ;
       platforms = listOf (either str attrs); # see lib.meta.platformMatch
     in
@@ -279,6 +280,12 @@ let
       maintainers = listOf attrs; # TODO use the maintainer type from lib/tests/maintainer-module.nix
       nonTeamMaintainers = listOf attrs; # TODO use the maintainer type from lib/tests/maintainer-module.nix
       teams = listOf attrs; # TODO similar to maintainers, use a teams type
+      categories =
+        let
+          flatten = x: builtins.filter isAttrs (builtins.concatLists (map attrValues (attrValues x)));
+          categoriesType = enum (flatten (import ../../../lib/categories.nix));
+        in
+        either categoriesType (listOf categoriesType);
       priority = int;
       pkgConfigModules = listOf str;
       inherit platforms;
