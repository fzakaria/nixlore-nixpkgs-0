From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] aspino: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:23:05 +0000
Message-ID: <516135.patch.f8bf5504ad1e@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/f8bf5504ad1e72819e6b8d38b7f8eee22613b3eb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aspino/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/aspino/package.nix b/pkgs/by-name/as/aspino/package.nix
index bf76293354d2..65a81467075e 100644
--- a/pkgs/by-name/as/aspino/package.nix
+++ b/pkgs/by-name/as/aspino/package.nix
@@ -32,11 +32,11 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "GCC = g++" "GCC = c++"
+      --replace-fail "GCC = g++" "GCC = c++"
     substituteInPlace src/main.cc \
-      --replace "defined(__linux__)" "defined(__linux__) && defined(__x86_64__)"
+      --replace-fail "defined(__linux__)" "defined(__linux__) && defined(__x86_64__)"
     substituteInPlace src/MaxSatSolver.cc \
-      --replace "occ[i][sign(softLiterals[j])] > 0" "occ[i][sign(softLiterals[j])] != 0"
+      --replace-fail "occ[i][sign(softLiterals[j])] > 0" "occ[i][sign(softLiterals[j])] != 0"
   '';
 
   preBuild = ''
