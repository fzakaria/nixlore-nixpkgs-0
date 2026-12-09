From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixos/zoom-us: use a list instead of lib.singleton
Date: Wed, 09 Dec 2026 16:47:18 +0000
Message-ID: <599919.patch.66f134f21bcc@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/66f134f21bcce24a901bfe65a94c5b5700d10884
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zoom-us.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/zoom-us.nix b/nixos/modules/programs/zoom-us.nix
index a8674f3645bd..22aa2ae3abd1 100644
--- a/nixos/modules/programs/zoom-us.nix
+++ b/nixos/modules/programs/zoom-us.nix
@@ -11,8 +11,8 @@
     package = lib.mkPackageOption pkgs "zoom-us" { };
   };
 
-  config.environment.systemPackages = lib.mkIf config.programs.zoom-us.enable (
-    lib.singleton (
+  config.environment.systemPackages = lib.mkIf config.programs.zoom-us.enable [
+    (
       # The pattern here is to use the already-overridden value, or provide a default based on the
       # configuration elsewhere.
       config.programs.zoom-us.package.override (prev: {
@@ -33,5 +33,5 @@
           );
       })
     )
-  );
+  ];
 }
