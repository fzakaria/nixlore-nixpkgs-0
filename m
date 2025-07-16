From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] iptables: remove explicit pruneLibtoolFiles
Date: Wed, 16 Jul 2025 20:24:52 +0000
Message-ID: <425903.patch.ddde5edab27d@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/ddde5edab27d03db5813ea7d915c30ca3c974f9b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It takes to 705babcdf0358 which predates adding the prune-libtool-files hook to the stdenv.
---
 pkgs/os-specific/linux/iptables/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
index a37b6cb4ac95..c2b6cb820035 100644
--- a/pkgs/os-specific/linux/iptables/default.nix
+++ b/pkgs/os-specific/linux/iptables/default.nix
@@ -4,7 +4,6 @@
   fetchurl,
   autoreconfHook,
   pkg-config,
-  pruneLibtoolFiles,
   flex,
   bison,
   libmnl,
@@ -34,7 +33,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    pruneLibtoolFiles
     flex
     bison
   ];
