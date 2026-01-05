From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] igprof: fix build with cmake4
Date: Mon, 05 Jan 2026 20:59:54 +0000
Message-ID: <477278.patch.352584617b29@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/352584617b2924385be682bf4bf31a95fa6b203d
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efb37ae85a3b82f4f3748a928e9d1d2fc377337b)
---
 pkgs/by-name/ig/igprof/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ig/igprof/package.nix b/pkgs/by-name/ig/igprof/package.nix
index 2b5d3cf946a0..b188a0dfbadf 100644
--- a/pkgs/by-name/ig/igprof/package.nix
+++ b/pkgs/by-name/ig/igprof/package.nix
@@ -20,7 +20,10 @@ stdenv.mkDerivation rec {
   };
 
   postPatch = ''
-    substituteInPlace src/igprof --replace libigprof.so $out/lib/libigprof.so
+    substituteInPlace src/igprof \
+      --replace-fail libigprof.so $out/lib/libigprof.so
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)"
   '';
 
   buildInputs = [
