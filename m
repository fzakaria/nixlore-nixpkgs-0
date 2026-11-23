From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] aspell: enable strictDeps
Date: Mon, 23 Nov 2026 18:02:54 +0000
Message-ID: <592206.patch.f846810c5145@nixpkgs.nixlore.dev>
In-Reply-To: <592206@nixpkgs.nixlore.dev>
References: <592206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592206/commits/f846810c514533dbe9eea1e29646d8eaa94f217a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
index db294c8325bd..67435de93a74 100644
--- a/pkgs/development/libraries/aspell/default.nix
+++ b/pkgs/development/libraries/aspell/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchzip,
   perl,
+  bashNonInteractive,
   ncurses,
 
   # for tests
@@ -45,8 +46,13 @@ stdenv.mkDerivation rec {
   buildInputs = [
     ncurses
     perl
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
+    bashNonInteractive
   ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   preConfigure = ''
