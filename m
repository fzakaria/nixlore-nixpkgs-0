From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hockeypuck: add NGI team
Date: Sun, 06 Sep 2026 08:59:44 +0000
Message-ID: <560474.patch.ac14dcdeaa64@nixpkgs.nixlore.dev>
In-Reply-To: <560474@nixpkgs.nixlore.dev>
References: <560474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560474/commits/ac14dcdeaa64d08a69cb5b441cc288f8f72f83f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 928065b6a678a28fb4ef59ced6757496eb4bb290)
---
 nixos/modules/services/security/hockeypuck.nix | 2 +-
 nixos/tests/hockeypuck.nix                     | 2 +-
 pkgs/by-name/ho/hockeypuck-web/package.nix     | 1 +
 pkgs/by-name/ho/hockeypuck/package.nix         | 1 +
 4 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/hockeypuck.nix b/nixos/modules/services/security/hockeypuck.nix
index 785dc15393f9..b021eac7d463 100644
--- a/nixos/modules/services/security/hockeypuck.nix
+++ b/nixos/modules/services/security/hockeypuck.nix
@@ -10,7 +10,7 @@ let
   settingsFormat = pkgs.formats.toml { };
 in
 {
-  meta.maintainers = [ ];
+  meta.maintainers = lib.teams.ngi.members;
 
   options.services.hockeypuck = {
     enable = lib.mkEnableOption "Hockeypuck OpenPGP Key Server";
diff --git a/nixos/tests/hockeypuck.nix b/nixos/tests/hockeypuck.nix
index ba6549f6cdf4..2b43ef5eaf3b 100644
--- a/nixos/tests/hockeypuck.nix
+++ b/nixos/tests/hockeypuck.nix
@@ -25,7 +25,7 @@ let
 in
 {
   name = "hockeypuck";
-  meta.maintainers = [ ];
+  meta.maintainers = lib.teams.ngi.members;
 
   nodes.machine =
     { ... }:
diff --git a/pkgs/by-name/ho/hockeypuck-web/package.nix b/pkgs/by-name/ho/hockeypuck-web/package.nix
index d267bba0f1f4..7e2abda87e2f 100644
--- a/pkgs/by-name/ho/hockeypuck-web/package.nix
+++ b/pkgs/by-name/ho/hockeypuck-web/package.nix
@@ -26,5 +26,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/hockeypuck/hockeypuck";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
   };
 }
diff --git a/pkgs/by-name/ho/hockeypuck/package.nix b/pkgs/by-name/ho/hockeypuck/package.nix
index 095d6d02990f..d3ce5fda14d2 100644
--- a/pkgs/by-name/ho/hockeypuck/package.nix
+++ b/pkgs/by-name/ho/hockeypuck/package.nix
@@ -27,5 +27,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/hockeypuck/hockeypuck";
     license = lib.licenses.agpl3Plus;
     maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
   };
 })
