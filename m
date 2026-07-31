From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: 1.17.0 -> 1.18.0
Date: Fri, 31 Jul 2026 04:00:53 +0000
Message-ID: <547629.patch.2c2e0208449f@nixpkgs.nixlore.dev>
In-Reply-To: <547629@nixpkgs.nixlore.dev>
References: <547629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547629/commits/2c2e0208449f5355b0087c1821934b416d7976c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gleam-lang/gleam/blob/v1.18.0/changelog/v1.18.md
(cherry picked from commit 2647fe1c9cead38aabd8839841277d4e7fad98ac)
---
 pkgs/by-name/gl/gleam/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 928c7f2613e3..d50bc293674e 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -17,22 +17,25 @@
 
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
     erlang
   ];
 
+  # tests need >= 1.96.0 for assert_matches! stabilization
+  doCheck = false;
+
   nativeCheckInputs = [
     # used by several tests
     git
@@ -49,6 +52,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # These tests make network requests
     "--skip=tests::echo::echo_dict"
     "--skip=tests::escript_success_with_dependency"
+    # checks files that would be gitignored, but we're not in a git repo
+    "--skip=tests::all_files_have_copyright_notice"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # Snapshot tests fail because a warning is shown on stdout
