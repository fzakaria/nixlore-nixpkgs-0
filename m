From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/39] nearcore: prepare for structuredAttrs by moving OPENSSL_NO_VENDOR into env
Date: Fri, 19 Dec 2025 22:21:12 +0000
Message-ID: <472529.patch.8daf6d426f51@nixpkgs.nixlore.dev>
In-Reply-To: <472529@nixpkgs.nixlore.dev>
References: <472529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472529/commits/8daf6d426f516ea78ddc929deec21471ebc155cc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nearcore/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nearcore/package.nix b/pkgs/by-name/ne/nearcore/package.nix
index 5bb712ce75e4..0d1be4a5d9c3 100644
--- a/pkgs/by-name/ne/nearcore/package.nix
+++ b/pkgs/by-name/ne/nearcore/package.nix
@@ -29,11 +29,13 @@ rustPlatform.buildRustPackage rec {
       --replace 'get_git_version()?' '"nix:${version}"'
   '';
 
-  CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
-  CARGO_PROFILE_RELEASE_LTO = "fat";
-  NEAR_RELEASE_BUILD = "release";
+  env = {
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
+    CARGO_PROFILE_RELEASE_LTO = "fat";
+    NEAR_RELEASE_BUILD = "release";
 
-  OPENSSL_NO_VENDOR = 1; # we want to link to OpenSSL provided by Nix
+    OPENSSL_NO_VENDOR = 1; # we want to link to OpenSSL provided by Nix
+  };
 
   # don't build SDK samples that require wasm-enabled rust
   buildAndTestSubdir = "neard";
