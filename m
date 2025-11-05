From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] joplin-cli: fix build on darwin
Date: Wed, 05 Nov 2025 21:35:02 +0000
Message-ID: <458949.patch.36a907126d72@nixpkgs.nixlore.dev>
In-Reply-To: <458949@nixpkgs.nixlore.dev>
References: <458949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458949/commits/36a907126d722a42d374d16fbd83091b8ba866b4
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fugi <me@fugi.dev>
---
 pkgs/by-name/jo/joplin-cli/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-cli/package.nix b/pkgs/by-name/jo/joplin-cli/package.nix
index 17e9942be237..58bb0e5ad2f0 100644
--- a/pkgs/by-name/jo/joplin-cli/package.nix
+++ b/pkgs/by-name/jo/joplin-cli/package.nix
@@ -8,6 +8,9 @@
   pkg-config,
   libsecret,
   rsync,
+  xcbuild,
+  buildPackages,
+  clang_20,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "laurent22";
     repo = "joplin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nWQa+/UJIjCsK0a5IimqcBnD2hrjUHTVdrzb5QKBevw=";
+    postFetch = ''
+      # there's a file with a weird name that causes a hash mismatch on darwin
+      rm $out/packages/app-cli/tests/support/photo*
+    '';
+    hash = "sha256-p9MY7E0qa7LcXBpGs/DmX2A2jXQoOPYiRo/nEzkkQd0=";
   };
 
   missingHashes = ./missing-hashes.json;
@@ -36,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     libsecret
     rsync
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild
+    buildPackages.cctools
+    clang_20 # clang_21 breaks keytar, sqlite
   ];
 
   buildInputs = [
