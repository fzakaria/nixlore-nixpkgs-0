From: "ArcOnyx" <11323309+arconyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: move erlang to nativeCheckInputs
Date: Fri, 04 Sep 2026 08:51:53 +0000
Message-ID: <559805.patch.dfa8c9d73d80@nixpkgs.nixlore.dev>
In-Reply-To: <559805@nixpkgs.nixlore.dev>
References: <559805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559805/commits/dfa8c9d73d80def6d1cdfc0b64f20f8634112cb8
X-GitHub-Login: arconyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Erlang is only required for tests, not at build time.
---
 pkgs/by-name/gl/gleam/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 5bf606a2ebf3..432b248bd0a2 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -30,13 +30,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    beamPackages.erlang
   ];
 
   nativeCheckInputs = [
     # used by several tests
     git
 
+    # erlang runtime is used for integration tests
+    beamPackages.erlang
+
     # js runtimes used for integration tests
     nodejs
     bun
