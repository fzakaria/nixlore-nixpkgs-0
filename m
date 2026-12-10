From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddnet: use mold over ld.gold
Date: Thu, 10 Dec 2026 09:50:08 +0000
Message-ID: <600261.patch.1dd4440220cf@nixpkgs.nixlore.dev>
In-Reply-To: <600261@nixpkgs.nixlore.dev>
References: <600261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600261/commits/1dd4440220cff79a8039d0ac5ca0a7c1ea2a90f3
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build tries mold, lld, then ld.gold. GNU gold is deprecated so
provide mold.
---
 pkgs/by-name/dd/ddnet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index 600ee7f5c8d5..d2a175f9a9d5 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cargo,
   cmake,
+  mold,
   ninja,
   pkg-config,
   rustPlatform,
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    mold
     ninja
     pkg-config
     rustc
