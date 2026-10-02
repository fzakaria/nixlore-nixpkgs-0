From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] WIP: add pkgsReverseCross
Date: Fri, 02 Oct 2026 16:37:55 +0000
Message-ID: <569501.patch.8c2412b64c6c@nixpkgs.nixlore.dev>
In-Reply-To: <569501@nixpkgs.nixlore.dev>
References: <569501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569501/commits/8c2412b64c6c92d7f9d3abc4f89a0544b56a9148
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e42a77c8a111..69abb3c1d0a8 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -207,6 +207,13 @@ let
     # will refer to the "hello" package built for the ARM6-based
     # Raspberry Pi.
     pkgsCross = lib.mapAttrs (n: crossSystem: nixpkgsFun { inherit crossSystem; }) lib.systems.examples;
+    pkgsReverseCross = lib.mapAttrs (
+      n: localSystem:
+      nixpkgsFun {
+        inherit localSystem;
+        crossSystem = stdenv.hostPlatform.system;
+      }
+    ) lib.systems.examples;
 
     # All packages built for i686 Linux.
     # Used by wine, firefox with debugging version of Flash, ...
