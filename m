From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabularis: 0.28.0 -> 0.29.0
Date: Sun, 25 Oct 2026 23:15:23 +0000
Message-ID: <579012.patch.3660273ac2ab@nixpkgs.nixlore.dev>
In-Reply-To: <579012@nixpkgs.nixlore.dev>
References: <579012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579012/commits/3660273ac2abb87759b5a23890d6f7c81257c90c
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabularis/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
index a5e48800bc5d..f2f25e09b8f9 100644
--- a/pkgs/by-name/ta/tabularis/package.nix
+++ b/pkgs/by-name/ta/tabularis/package.nix
@@ -12,6 +12,7 @@
   webkitgtk_4_1,
   pkg-config,
   openssl,
+  cacert,
   nix-update-script,
 }:
 let
@@ -19,26 +20,26 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tabularis";
-  version = "0.28.0";
+  version = "0.29.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "TabularisDB";
     repo = "tabularis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BOfkHOg9nb4ZlGeni838Ymd1mAW/EWROQgtvQN1vhtE=";
+    hash = "sha256-u/sNbmUXHE76aOh/MgujuWXA0TOgnAcLgxcHRo3EJTI=";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-JQcIE4ihVELB5rSg6LWEGi5+a5SgNoLVAeCQJEVKhCg=";
+  cargoHash = "sha256-fJnlkmjSAlK5G7+y8LnEyW8IlRDP9kJqLC9wTEtzUq4=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-KG5r3fCTxsblyCF3bgzZcgqlhAfIpGSiYLaKWTpwTvA=";
+    hash = "sha256-/E40mIMYLSQhoE/uxO6I+X3qdTdiyNOGKk1vI3FhJtA=";
   };
 
   postPatch = ''
@@ -64,6 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
+  nativeCheckInputs = [ cacert ];
+
   # Fails in sandbox
   checkFlags = map (x: "--skip=${x}") [
     "plugins::compat::tests::json_suffix_url_takes_legacy_path"
