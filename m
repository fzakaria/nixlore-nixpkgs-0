From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/go-neb: move mkRemovedOptionModule to rename.nix
Date: Wed, 09 Sep 2026 00:19:22 +0000
Message-ID: <561461.patch.78204cf31220@nixpkgs.nixlore.dev>
In-Reply-To: <561461@nixpkgs.nixlore.dev>
References: <561461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561461/commits/78204cf312204af06a0e59ca63e7a9c0186c8e43
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |  1 -
 nixos/modules/rename.nix                     |  4 ++++
 nixos/modules/services/networking/go-neb.nix | 10 ----------
 3 files changed, 4 insertions(+), 11 deletions(-)
 delete mode 100644 nixos/modules/services/networking/go-neb.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad42c9606bc6..dd2a09f305f8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1256,7 +1256,6 @@
   ./services/networking/gnunet.nix
   ./services/networking/go-autoconfig.nix
   ./services/networking/go-camo.nix
-  ./services/networking/go-neb.nix
   ./services/networking/go-shadowsocks2.nix
   ./services/networking/gobgpd.nix
   ./services/networking/godns.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 630e88beeb5b..1c59dccae9e1 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -486,6 +486,10 @@ in
       See https://www.isc.org/blogs/isc-dhcp-eol/ for details.
       Please switch to a different implementation like kea or dnsmasq.
     '')
+    (lib.mkRemovedOptionModule [ "services" "go-neb" ] ''
+      The Go-NEB project was discontinued by Matrix.org and archived in June
+      2023. Use matrix-hookshot or another maintained Matrix bot instead.
+    '')
     (mkRemovedOptionModule [ "services" "gsignond" ] ''
       The corresponding package was unmaintained, abandoned upstream, used outdated library and thus removed from nixpkgs.
     '')
diff --git a/nixos/modules/services/networking/go-neb.nix b/nixos/modules/services/networking/go-neb.nix
deleted file mode 100644
index 1e900c729acb..000000000000
--- a/nixos/modules/services/networking/go-neb.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ lib, ... }:
-
-{
-  imports = [
-    (lib.mkRemovedOptionModule [ "services" "go-neb" ] ''
-      The Go-NEB project was discontinued by Matrix.org and archived in June
-      2023. Use matrix-hookshot or another maintained Matrix bot instead.
-    '')
-  ];
-}
