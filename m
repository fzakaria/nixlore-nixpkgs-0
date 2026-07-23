From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] ocamlPackages.ocamlgraph_gtk: drop
Date: Thu, 23 Jul 2026 14:52:36 +0000
Message-ID: <544888.patch.a6f00aea9473@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/a6f00aea9473f61456d06e6a9b54eb43c194b20c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlgraph_gtk has a hard dependency on libgnomecanvas via lablgtk.
libgnomecanvas is being removed from Nixpkgs. however, all users in-tree
just use `ocamlPackages.ocamlgraph`, so we drop
`ocamlPackages.ocamlgraph_gtk` entirely.
---
 pkgs/development/ocaml-modules/ocamlgraph/gtk.nix | 15 ---------------
 pkgs/top-level/ocaml-packages.nix                 |  2 +-
 2 files changed, 1 insertion(+), 16 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/ocamlgraph/gtk.nix

diff --git a/pkgs/development/ocaml-modules/ocamlgraph/gtk.nix b/pkgs/development/ocaml-modules/ocamlgraph/gtk.nix
deleted file mode 100644
index 715957640205..000000000000
--- a/pkgs/development/ocaml-modules/ocamlgraph/gtk.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  buildDunePackage,
-  lablgtk,
-  ocamlgraph,
-}:
-
-buildDunePackage {
-  pname = "ocamlgraph_gtk";
-  inherit (ocamlgraph) version src meta;
-
-  propagatedBuildInputs = [
-    lablgtk
-    ocamlgraph
-  ];
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8a9c28fdc0d0..c2ce53b45cd5 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1573,7 +1573,6 @@ let
             { };
 
         ocamlgraph = callPackage ../development/ocaml-modules/ocamlgraph { };
-        ocamlgraph_gtk = callPackage ../development/ocaml-modules/ocamlgraph/gtk.nix { };
 
         ocamlify = callPackage ../development/tools/ocaml/ocamlify { };
 
@@ -2391,6 +2390,7 @@ let
         ocaml_lwt = throw "ocamlPackages.ocaml_lwt has been renamed to ocamlPackages.lwt"; # Added 2025-12-05
         ocaml_mysql = throw "ocamlPackages.ocaml_mysql is not maintained, use ocamlPackages.mariadb instead";
         ocamlfuse = throw "ocamlPackages.ocamlfuse has been removed as it depends on fuse2";
+        ocamlgraph_gtk = throw "ocamlPackages.ocamlgraph_gtk has been removed as it depends onlibgnomecanvas, which has been removed from Nixpkgs. Consider using ocamlPackages.ocamlgraph instead."; # Added 2026-07-23
         torch = throw "ocamlPackages.torch has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
       }
     )).overrideScope
