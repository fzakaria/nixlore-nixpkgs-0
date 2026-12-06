From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] cargo-limit: 0.0.10 -> 0.0.13
Date: Sun, 06 Dec 2026 17:28:37 +0000
Message-ID: <598381.patch.cbd23131c9ef@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/cbd23131c9ef48cf05422821d0a0ea2dae8cc7e0
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cargo-limit/cargo-limit/releases

Upstream adds the cargo-lzigbuild and cargo-llzigbuild binaries.

Run only the library and binary tests. The new tests/editor_data.rs
integration tests run "cargo install jaq" and build stub projects with
cargo. These operations need network access, thus they fail in the
sandbox. The 14 library unit tests continue to run.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ca/cargo-limit/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-limit/package.nix b/pkgs/by-name/ca/cargo-limit/package.nix
index df2293d90cd1..46a79557c186 100644
--- a/pkgs/by-name/ca/cargo-limit/package.nix
+++ b/pkgs/by-name/ca/cargo-limit/package.nix
@@ -7,16 +7,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-limit";
-  version = "0.0.10";
+  version = "0.0.13";
 
   src = fetchFromGitHub {
     owner = "cargo-limit";
     repo = "cargo-limit";
     tag = finalAttrs.version;
-    sha256 = "sha256-joWDB9fhCsYVZFZdr+Gfm4JaRlm5kj+CHp34Sx5iQYk=";
+    sha256 = "sha256-mtVH+jvB2S/TLv+hpWXlwux13VTI6aKrXwnSbgRPSas=";
   };
 
-  cargoHash = "sha256-+qXw4svnftjVL7STl1mPfJiYQQkmitHsNm1JT+0HSEk=";
+  cargoHash = "sha256-FQJ5DpA7vKtviwtYfmmvY50vMY21QsJk+9pi0iX9eWY=";
+
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
