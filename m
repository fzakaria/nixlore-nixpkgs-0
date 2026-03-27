From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] finit: allow configuring the `login` and `sysctl` binaries
Date: Fri, 27 Mar 2026 23:26:43 +0000
Message-ID: <504247.patch.e3dc2d666d29@nixpkgs.nixlore.dev>
In-Reply-To: <504247@nixpkgs.nixlore.dev>
References: <504247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504247/commits/e3dc2d666d2901cb84a723640459ae04935b7e15
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finit/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/finit/package.nix b/pkgs/by-name/fi/finit/package.nix
index 8d6672388dc5..77bc25ebbd3b 100644
--- a/pkgs/by-name/fi/finit/package.nix
+++ b/pkgs/by-name/fi/finit/package.nix
@@ -7,6 +7,8 @@
   libcap,
   libite,
   libuev,
+  shadow,
+  sysctl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -60,8 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
-    "-D_PATH_LOGIN=\"/run/current-system/sw/bin/login\""
-    "-DSYSCTL_PATH=\"/run/current-system/sw/bin/sysctl\""
+    "-D_PATH_LOGIN=\"${shadow}/bin/login\""
+    "-DSYSCTL_PATH=\"${sysctl}/bin/sysctl\""
   ];
 
   meta = {
