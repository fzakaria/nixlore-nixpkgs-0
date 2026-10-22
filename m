From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: 0.57.4 -> 0.60.1
Date: Thu, 22 Oct 2026 14:05:39 +0000
Message-ID: <577398.patch.a083196cc9fb@nixpkgs.nixlore.dev>
In-Reply-To: <577398@nixpkgs.nixlore.dev>
References: <577398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577398/commits/a083196cc9fb5f6c7e2b6dde532a62e30def080f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dprint/dprint/compare/0.57.4...0.60.1

Changelog: https://github.com/dprint/dprint/releases/tag/0.60.1

Without adding __darwinAllowLocalNetworking,
new tests failed in Darwin sandbox mode.

failures:
    utils::url::test::downloads_from_server
    utils::url::test::downloads_through_http_proxy
    utils::url::test::request_error_message_says_when_proxy_is_unreachable
    utils::url::test::request_error_message_when_cannot_connect
(cherry picked from commit 225397e29a67d1c6063dca21b61aa1b6054b3ec6)
---
 pkgs/by-name/dp/dprint/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 7eb0d438d877..0a7cf8736685 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.57.4";
+  version = "0.60.1";
 
   # Prefer repository rather than crate here
   #   - They have Cargo.lock in the repository
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-x746fFULv8/Na9JXbpDWbXXqONyQhcg5wOMJ6ntt73Y=";
+    hash = "sha256-frvCKrRWH2m1DhYf26LflyL5npG0xkcW9s9+Ji4Nl1Q=";
   };
 
-  cargoHash = "sha256-8H+znlW7tr59SLcQoh1cA6Bm38ouQ3JJQJffi7Kfj1w=";
+  cargoHash = "sha256-wPN+gsanyM57BK9KYkRoFN3tf8ZboIaYf+pJxK2CW40=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -32,6 +32,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Adding "libunwind" in buildInputs did not resolve it.
   env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-args=-Wl,-undefined,dynamic_lookup";
 
+  # Avoiding utils::url::test::* failures in the Darwin sandbox
+  __darwinAllowLocalNetworking = true;
+
   cargoBuildFlags = [
     "--package=dprint"
     # Required only for dprint package tests; the binary is removed in postInstall.
