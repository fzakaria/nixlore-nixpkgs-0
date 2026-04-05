From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ht: enable parallel building
Date: Sun, 05 Apr 2026 20:18:30 +0000
Message-ID: <507053.patch.a3975c372fe3@nixpkgs.nixlore.dev>
In-Reply-To: <507053@nixpkgs.nixlore.dev>
References: <507053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507053/commits/a3975c372fe38007ef68f49cbfa5a2c55c6d6aec
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine the build speeds up from 44s to 9s. About ~4.5x.
---
 pkgs/by-name/ht/ht/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ht/ht/package.nix b/pkgs/by-name/ht/ht/package.nix
index 822c66253825..7754c9ff0adf 100644
--- a/pkgs/by-name/ht/ht/package.nix
+++ b/pkgs/by-name/ht/ht/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     "CFLAGS=-std=gnu17"
   ];
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "File editor/viewer/analyzer for executables";
     homepage = "https://hte.sourceforge.net";
