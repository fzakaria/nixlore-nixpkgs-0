From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: 1.17.0 -> 1.18.0
Date: Wed, 29 Jul 2026 15:46:45 +0000
Message-ID: <547128.patch.2647fe1c9cea@nixpkgs.nixlore.dev>
In-Reply-To: <547128@nixpkgs.nixlore.dev>
References: <547128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547128/commits/2647fe1c9cead38aabd8839841277d4e7fad98ac
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gleam-lang/gleam/blob/v1.18.0/changelog/v1.18.md
---
 pkgs/by-name/gl/gleam/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index ec64c958c1c5..4ea57e07b227 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gleam";
-  version = "1.17.0";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "gleam-lang";
     repo = "gleam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lW57+JvinIHWhXuKagDcrfNDOUurIC53TjAxqrHN11I=";
+    hash = "sha256-Qq55vu/urXMKzDwJMvGMA6qIyYeMxhFGV03oijUBVNk=";
   };
 
-  cargoHash = "sha256-Wbmi/GyoflpDEnFC+1FicxqFJgOa8O2iUHwB7JcDuyU=";
+  cargoHash = "sha256-ZBpnRZo13f2UGbIfOC/S6yzVOoJf+t4ID5b8RleYf0g=";
 
   nativeBuildInputs = [
     pkg-config
@@ -49,6 +49,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # These tests make network requests
     "--skip=tests::echo::echo_dict"
     "--skip=tests::escript_success_with_dependency"
+    # checks files that would be gitignored, but we're not in a git repo
+    "--skip=tests::all_files_have_copyright_notice"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # Snapshot tests fail because a warning is shown on stdout
