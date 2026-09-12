From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove different-error
Date: Sat, 12 Sep 2026 13:47:48 +0000
Message-ID: <562598.patch.e5aad852a122@nixpkgs.nixlore.dev>
In-Reply-To: <562598@nixpkgs.nixlore.dev>
References: <562598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562598/commits/e5aad852a12208a6aa26ff6aaad71c0f1e9a4453
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 5 -----
 nixos/modules/services/networking/nordvpn.nix | 1 -
 nixos/tests/nordvpn.nix                       | 2 +-
 pkgs/by-name/no/nordvpn/package.nix           | 1 -
 4 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d7b227d8b507..17cf23b26223 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7280,11 +7280,6 @@
     githubId = 2096594;
     email = "Dietrich@Daroch.me";
   };
-  different-error = {
-    name = "Sanfer D'souza";
-    github = "different-error";
-    githubId = 9338001;
-  };
   different-name = {
     name = "different-name";
     email = "hello@different-name.dev";
diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index ede695808945..74fad7282532 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -167,7 +167,6 @@ in
   meta = {
     doc = ./nordvpn.md;
     maintainers = with lib.maintainers; [
-      different-error
       novalkun
     ];
   };
diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
index 59af7c54660f..c6e96b7b61ff 100644
--- a/nixos/tests/nordvpn.nix
+++ b/nixos/tests/nordvpn.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 {
   name = "nordvpn";
-  meta.maintainers = with lib.maintainers; [ different-error ];
+  meta.maintainers = [ ];
   nodes =
     let
       commonConfig = user: {
diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
index dd7cf6f63fad..1a20d30efb59 100644
--- a/pkgs/by-name/no/nordvpn/package.nix
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -24,7 +24,6 @@ let
       changelog = "${homepage}/releases/tag/${version}";
       license = lib.licenses.gpl3Only;
       maintainers = with lib.maintainers; [
-        different-error
         novalkun
       ];
       platforms = lib.platforms.linux;
