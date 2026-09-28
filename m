From: "Karl Ericsson" <git@services.karlericsson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-generate: fix build on darwin
Date: Mon, 28 Sep 2026 20:29:02 +0000
Message-ID: <568008.patch.b65eacbbaae0@nixpkgs.nixlore.dev>
In-Reply-To: <568008@nixpkgs.nixlore.dev>
References: <568008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568008/commits/b65eacbbaae09b55a5cc9c591f83bb61a809ad12
X-GitHub-Login: KarlEricsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-generate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-generate/package.nix b/pkgs/by-name/ca/cargo-generate/package.nix
index 46cfb273a7e0..7d666d1aa709 100644
--- a/pkgs/by-name/ca/cargo-generate/package.nix
+++ b/pkgs/by-name/ca/cargo-generate/package.nix
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=hooks_and_rhai::it_fails_when_a_system_command_returns_non_zero_exit_code"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "--skip=git::utils::should_canonicalize"
+    "--skip=utils::tests::should_canonicalize"
   ];
 
   env = {
