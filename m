From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmctools: fix build
Date: Fri, 23 Jan 2026 04:58:03 +0000
Message-ID: <482924.patch.4aa2c4286469@nixpkgs.nixlore.dev>
In-Reply-To: <482924@nixpkgs.nixlore.dev>
References: <482924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482924/commits/4aa2c4286469b61f39797a7e12e47f6e37cc44c8
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #482921
---
 pkgs/by-name/os/osmctools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/os/osmctools/package.nix b/pkgs/by-name/os/osmctools/package.nix
index c40175e388ae..116f0fdfbfe4 100644
--- a/pkgs/by-name/os/osmctools/package.nix
+++ b/pkgs/by-name/os/osmctools/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ zlib ];
 
+  # Fix build with gcc15 (-std=gnu23)
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
+
   meta = {
     description = "Command line tools for transforming Open Street Map files";
     homepage = [
