From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nginx: keep module derivations out of the runtime closure
Date: Tue, 08 Sep 2026 11:58:12 +0000
Message-ID: <561233.patch.3d3f4c733a15@nixpkgs.nixlore.dev>
In-Reply-To: <561233@nixpkgs.nixlore.dev>
References: <561233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561233/commits/3d3f4c733a15a565b2b8f535242da545d92792ae
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each module is copied to a directory named after its store path, and
nginx bakes that path into the binary. Use stripHash for the copy, and
disallow references to the modules themselves instead of to their src.

Assisted-by: Claude:claude-fable-5-1
---
 pkgs/servers/http/nginx/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index ee5cbca73e81..c5bc14767df6 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -216,7 +216,7 @@ stdenv.mkDerivation {
   # Make all modules source trees writable
   + ''
     addModule() {
-      local dst="$NIX_BUILD_TOP/$(basename "$2")"
+      local dst="$NIX_BUILD_TOP/$(stripHash "$2")"
       cp --recursive "$2" "$dst"
       chmod --recursive +w "$dst"
       appendToVar configureFlags "$1=$dst"
@@ -281,7 +281,7 @@ stdenv.mkDerivation {
   ''
   + preInstall;
 
-  disallowedReferences = map (m: m.src) modules;
+  disallowedReferences = modules;
 
   stripDebugList = [
     "bin"
