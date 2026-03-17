From: "fallenbagel" <98979876+Fallenbagel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: add fallenbagel to the maintainers
Date: Tue, 17 Mar 2026 18:26:23 +0000
Message-ID: <500782.patch.25ac4006056c@nixpkgs.nixlore.dev>
In-Reply-To: <500782@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782/commits/25ac4006056c8f19505ee7736c7a0fe03844c58a
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicolas Dumazet <nicdumz.commits@gmail.com>
---
 maintainers/maintainer-list.nix       | 6 ++++++
 nixos/modules/services/misc/seerr.nix | 5 ++++-
 nixos/tests/seerr.nix                 | 5 ++++-
 pkgs/by-name/se/seerr/package.nix     | 5 ++++-
 4 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 49a4cbcb7956..760f661cb50b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8508,6 +8508,12 @@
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
index cd8f40d7158a..350a81158f56 100644
--- a/nixos/modules/services/misc/seerr.nix
+++ b/nixos/modules/services/misc/seerr.nix
@@ -12,7 +12,10 @@ in
     (lib.mkRenamedOptionModule [ "services" "jellyseerr" ] [ "services" "seerr" ])
   ];
 
-  meta.maintainers = [ lib.maintainers.camillemndn ];
+  meta.maintainers = with lib.maintainers; [
+    camillemndn
+    fallenbagel
+  ];
 
   options.services.seerr = {
     enable = lib.mkEnableOption "Seerr, a requests manager for Jellyfin";
diff --git a/nixos/tests/seerr.nix b/nixos/tests/seerr.nix
index 7fc2aef08219..9fb951489e2d 100644
--- a/nixos/tests/seerr.nix
+++ b/nixos/tests/seerr.nix
@@ -1,7 +1,10 @@
 { lib, ... }:
 {
   name = "seerr";
-  meta.maintainers = with lib.maintainers; [ matteopacini ];
+  meta.maintainers = with lib.maintainers; [
+    matteopacini
+    fallenbagel
+  ];
 
   nodes.machine =
     { pkgs, ... }:
diff --git a/pkgs/by-name/se/seerr/package.nix b/pkgs/by-name/se/seerr/package.nix
index e8d2d3f52bcb..16c59d0ece15 100644
--- a/pkgs/by-name/se/seerr/package.nix
+++ b/pkgs/by-name/se/seerr/package.nix
@@ -92,7 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open-source media request and discovery manager for Jellyfin, Plex, and Emby";
     homepage = "https://github.com/seerr-team/seerr";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ camillemndn ];
+    maintainers = with lib.maintainers; [
+      camillemndn
+      fallenbagel
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "seerr";
   };
