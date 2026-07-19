From: "Polina Vishneva" <poli@0iq.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: install the Tcl package into its own subdirectory
Date: Sun, 19 Jul 2026 20:59:06 +0000
Message-ID: <543623.patch.4aabc07914eb@nixpkgs.nixlore.dev>
In-Reply-To: <543623@nixpkgs.nixlore.dev>
References: <543623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543623/commits/4aabc07914eb1386ec2914026f289d609624c87c
X-GitHub-Login: poli0iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tcl's second libsqlite3*, if put in lib/, gets dlopened by libgda6
instead of the actual library, which leads to a segfault.

Follow what other Tcl modules do (e.g. sqlcipher): install it
separately.
---
 pkgs/development/libraries/sqlite/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 07ebaf36371c..f73e92022b74 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -76,7 +76,8 @@ stdenv.mkDerivation rec {
   # on a per-output basis.
   setOutputFlags = false;
 
-  env.TCLLIBDIR = "${placeholder "out"}/lib";
+  # Follow other Tcl modules.
+  env.TCLLIBDIR = "${placeholder "out"}/lib/sqlite${version}";
 
   configureFlags = [
     "--bindir=${placeholder "bin"}/bin"
