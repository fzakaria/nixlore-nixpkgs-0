From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roapi-http: use default features when building package
Date: Fri, 09 Oct 2026 14:47:08 +0000
Message-ID: <572152.patch.81e6c280a8aa@nixpkgs.nixlore.dev>
In-Reply-To: <572152@nixpkgs.nixlore.dev>
References: <572152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572152/commits/81e6c280a8aaa2ba0b37bb9643f48a3f0d94a5c1
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roapi-http/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ro/roapi-http/package.nix b/pkgs/by-name/ro/roapi-http/package.nix
index 068ec508eecd..80fe42e4f588 100644
--- a/pkgs/by-name/ro/roapi-http/package.nix
+++ b/pkgs/by-name/ro/roapi-http/package.nix
@@ -21,10 +21,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  # snmalloc fails to compile on Darwin, and upstream doesn't use it for Linux
-  buildNoDefaultFeatures = true;
-  buildFeatures = [ "rustls" ];
-
   # the crate uses `#![deny(warnings)]`, which breaks with lints added by
   # newer rustc releases than the code was written against
   env.RUSTFLAGS = "--cap-lints warn";
