From: "fallenbagel" <98979876+Fallenbagel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add fallenbagel to the maintainers
Date: Wed, 08 Oct 2025 22:23:16 +0000
Message-ID: <450093.patch.117da18dafc0@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093/commits/117da18dafc09de99fa8000c87e66774776ef7cc
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 6 ++++++
 nixos/modules/services/misc/seerr.nix | 2 +-
 nixos/tests/seerr.nix                 | 2 +-
 pkgs/by-name/se/seerr/package.nix     | 2 +-
 4 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff8e1d013a64..58d522bb55dc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8404,6 +8404,12 @@
     githubId = 88741530;
     name = "Fabian Rigoll";
   };
+  fallenbagel = {
+    name = "fallenbagel";
+    github = "fallenbagel";
+    githubId = 98979876;
+    email = "hello@fallenbagel.com";
+  };
   famfo = {
     name = "famfo";
     email = "famfo+nixpkgs@famfo.xyz";
diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
index f771dddb6ec4..22d6259e913a 100644
--- a/nixos/modules/services/misc/seerr.nix
+++ b/nixos/modules/services/misc/seerr.nix
@@ -8,7 +8,7 @@ let
   cfg = config.services.seerr;
 in
 {
-  meta.maintainers = [ lib.maintainers.camillemndn ];
+  meta.maintainers = with lib.maintainers; [ camillemndn fallenbagel ];
 
   options.services.seerr = {
     enable = lib.mkEnableOption ''Seerr, a requests manager for Jellyfin'';
diff --git a/nixos/tests/seerr.nix b/nixos/tests/seerr.nix
index 7fc2aef08219..9d55eec6b6cd 100644
--- a/nixos/tests/seerr.nix
+++ b/nixos/tests/seerr.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 {
   name = "seerr";
-  meta.maintainers = with lib.maintainers; [ matteopacini ];
+  meta.maintainers = with lib.maintainers; [ matteopacini fallenbagel ];
 
   nodes.machine =
     { pkgs, ... }:
diff --git a/pkgs/by-name/se/seerr/package.nix b/pkgs/by-name/se/seerr/package.nix
index 71de7fe20e7a..a21d46f94a99 100644
--- a/pkgs/by-name/se/seerr/package.nix
+++ b/pkgs/by-name/se/seerr/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open-source media request and discovery manager for Jellyfin, Plex, and Emby";
     homepage = "https://github.com/seerr-team/seerr";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.camillemndn ];
+    maintainers = with lib.maintainers; [ camillemndn fallenbagel ];
     platforms = lib.platforms.linux;
     mainProgram = "seerr";
   };
