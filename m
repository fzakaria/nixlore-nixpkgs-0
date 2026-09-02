From: "Victor Hooi" <victorhooi@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: 18.19.0 -> 18.21.0
Date: Wed, 02 Sep 2026 13:04:17 +0000
Message-ID: <559134.patch.d214ef56b7d9@nixpkgs.nixlore.dev>
In-Reply-To: <559134@nixpkgs.nixlore.dev>
References: <559134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559134/commits/d214ef56b7d99b2e0a1cd5195f8d6e0ca68ac1c5
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/atuinsh/atuin/releases/tag/v18.20.0
https://github.com/atuinsh/atuin/releases/tag/v18.20.1
https://github.com/atuinsh/atuin/releases/tag/v18.21.0

Drop the postPatch that rewrote /bin/cat in the atuin-pty-proxy
integration tests: upstream removed those tests in 18.20.0
(atuinsh/atuin#3988), so substituteInPlace now aborts on the missing
files. This is what stopped r-ryantm from opening the 18.20.1 bump.

Upstream raised its minimum Rust to 1.98 in 18.20.0
(atuinsh/atuin#3964), so this depends on rustc 1.98 (#554749) having
reached master.

18.20.1 also gives the Nushell up-arrow binding a unique name
(atuinsh/atuin#3975), which silences the shared_keybindings_name
warning Nushell 0.115 prints on every shell start.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/at/atuin/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 06bacaf85e2b..166007ec881b 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -12,21 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "atuin";
-  version = "18.19.0";
+  version = "18.21.0";
 
   src = fetchFromGitHub {
     owner = "atuinsh";
     repo = "atuin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P+57HkZ2Xl2sFBNw8zaaX91DF47DVQQswXAziu5h4NM=";
+    hash = "sha256-kz8qdgxg79jX3hfPi7EY9c9SmFqUK6lWnMTLb3TKDQQ=";
   };
 
-  cargoHash = "sha256-15H0BwkJZ8Khu6H9K31VBxYRy8b/KhK32/b5kaxmRjw=";
-
-  postPatch = ''
-    substituteInPlace crates/atuin-pty-proxy/tests/{fd_pressure,subscriber}.rs \
-      --replace-fail "/bin/cat" "cat"
-  '';
+  cargoHash = "sha256-chuGpLq8XAZrCCtx2L/tVQSXNLrTgG2rnBGcCEvDjFg=";
 
   # atuin's default features include 'check-updates', which do not make sense
   # for distribution builds. List all other default features.
@@ -72,6 +67,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export HOME=$(mktemp -d)
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     tests = {
       inherit (nixosTests) atuin atuin-programs;
