From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dtrx: use unwrapped binutils
Date: Mon, 08 Jun 2026 01:58:18 +0000
Message-ID: <529351.patch.592d5a1f3cdf@nixpkgs.nixlore.dev>
In-Reply-To: <529351@nixpkgs.nixlore.dev>
References: <529351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529351/commits/592d5a1f3cdf9fdf6b4e0ac0e1fca937bc7e43c4
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is for runtime use -- we don't need the stdenv/cc integration
which wrapped `binutils` provides.
---
 pkgs/by-name/dt/dtrx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dt/dtrx/package.nix b/pkgs/by-name/dt/dtrx/package.nix
index 49949f116e0b..afa0e11fa035 100644
--- a/pkgs/by-name/dt/dtrx/package.nix
+++ b/pkgs/by-name/dt/dtrx/package.nix
@@ -1,6 +1,6 @@
 {
   arj,
-  binutils,
+  binutils-unwrapped,
   brotli,
   bzip2,
   cabextract,
@@ -28,7 +28,7 @@
 }:
 let
   archivers = [
-    binutils
+    binutils-unwrapped
     brotli
     bzip2
     cabextract
