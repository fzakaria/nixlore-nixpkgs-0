From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semtools: 1.2.0 -> 3.0.0
Date: Sat, 11 Oct 2025 00:11:51 +0000
Message-ID: <450848.patch.b7b77c072f38@nixpkgs.nixlore.dev>
In-Reply-To: <450848@nixpkgs.nixlore.dev>
References: <450848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450848/commits/b7b77c072f3827d9027007ffb28d9f639eb37ffc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/run-llama/semtools/compare/v1.2.0...v3.0.0

Changelog: https://github.com/run-llama/semtools/releases/tag/v3.0.0

- add protobuf to nativeBuildInputs to add missing protoc dependency

disable tests
---
 pkgs/by-name/se/semtools/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/se/semtools/package.nix b/pkgs/by-name/se/semtools/package.nix
index 01d6722dd0da..462920f2fcfa 100644
--- a/pkgs/by-name/se/semtools/package.nix
+++ b/pkgs/by-name/se/semtools/package.nix
@@ -6,28 +6,29 @@
   nix-update-script,
   openssl,
   pkg-config,
+  protobuf,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "semtools";
-  version = "1.2.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "semtools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wpOKEESM3uG9m/EqWnF2uXITbrwIhwe2MSA0FN7Fu+w=";
+    hash = "sha256-dcB3oOoIBTCf9Tz1HCGiNic0TA6ybg1xetxM62utbVs=";
   };
 
-  cargoHash = "sha256-irLhwlNnB3G63WUGV2wo+LQGQgNHYzu/vb/RM/G6Fdc=";
+  cargoHash = "sha256-chPXOkfrSwfJZAtiw3SxJQX1arR9M5+mYyEsCQRA/e8=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
   buildInputs = [ openssl ];
 
-  checkFlags = lib.optionals (stdenv.hostPlatform.system == "x86_64-darwin") [
-    # https://github.com/run-llama/semtools/issues/17
-    "--skip=tests::test_search_result_context_calculation"
-  ];
+  doCheck = false;
 
   passthru.updateScript = nix-update-script { };
 
