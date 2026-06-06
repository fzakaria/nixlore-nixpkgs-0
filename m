From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: drop redundant crossOverlays defaults
Date: Sat, 06 Jun 2026 01:19:48 +0000
Message-ID: <528635.patch.b9e520627402@nixpkgs.nixlore.dev>
In-Reply-To: <528635@nixpkgs.nixlore.dev>
References: <528635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528635/commits/b9e52062740278903f9db96940a8a6803deaa4b2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only callers are pkgs/top-level/default.nix and pkgs/stdenv/cross/default.nix always pass crossOverlays. Make the
argument required to keep the internal interface explicit.
---
 pkgs/stdenv/cross/default.nix | 2 +-
 pkgs/stdenv/default.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index b194c780a319..f2adc91e2bb1 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -4,7 +4,7 @@
   crossSystem,
   config,
   overlays,
-  crossOverlays ? [ ],
+  crossOverlays,
 }:
 
 let
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 3e8a062ac6c0..9e573477f290 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -12,7 +12,7 @@
   crossSystem,
   config,
   overlays,
-  crossOverlays ? [ ],
+  crossOverlays,
 }:
 
 let
