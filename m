From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: 0.112.1 -> 0.112.2
Date: Wed, 15 Apr 2026 23:27:04 +0000
Message-ID: <510439.patch.2f1dea39287f@nixpkgs.nixlore.dev>
In-Reply-To: <510439@nixpkgs.nixlore.dev>
References: <510439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510439/commits/2f1dea39287f84dd1ef8906e578a87505ca9856d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nushell/nushell/compare/0.112.1...0.112.2
---
 pkgs/by-name/nu/nushell/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 2555ec7ad100..342f64aa4af0 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -24,16 +24,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # NOTE: when updating this to a new non-patch version, please also try to
   # update the plugins. Plugins only work if they are compiled for the same
   # major/minor version.
-  version = "0.112.1";
+  version = "0.112.2";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nushell";
     tag = finalAttrs.version;
-    hash = "sha256-y0EfP95XEVvse0xaSWK5Yr748tTVYRG7Bx+Qf5JrlYY=";
+    hash = "sha256-wc7mfbwkJO5gq9mwsiTVx74+btqU6Ox8tPhnXkfmXRU=";
   };
 
-  cargoHash = "sha256-Y/yaWj2akccehFVxrGHrsjzZd02L8qE9KoSSwzAeEwg=";
+  cargoHash = "sha256-KBDgICbdYcqgMLtUXWQsMPe1fO7zT4NcavAyS2i0cDc=";
 
   nativeBuildInputs = [
     pkg-config
@@ -75,6 +75,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "plugins::stress_internals::test_local_socket"
 
         # Error:   × I/O error: Operation not permitted (os error 1)
+        "shell::environment::env::env_shlvl_in_exec_repl"
+        "shell::environment::env::env_shlvl_in_repl"
         "shell::environment::env::path_is_a_list_in_repl"
       ];
 
