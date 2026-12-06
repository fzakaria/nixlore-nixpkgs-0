From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bencher-cli: 0.6.17 -> 0.6.19
Date: Sun, 06 Dec 2026 23:42:49 +0000
Message-ID: <598506.patch.54f1f2f08423@nixpkgs.nixlore.dev>
In-Reply-To: <598506@nixpkgs.nixlore.dev>
References: <598506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598506/commits/54f1f2f084230b0742df9224ba19e85211e6f57e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/be/bencher-cli/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bencher-cli/package.nix b/pkgs/by-name/be/bencher-cli/package.nix
index 91d0c15e22f8..e513f419a037 100644
--- a/pkgs/by-name/be/bencher-cli/package.nix
+++ b/pkgs/by-name/be/bencher-cli/package.nix
@@ -11,17 +11,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bencher-cli";
-  version = "0.6.17";
+  version = "0.6.19";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bencherdev";
     repo = "bencher";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UNB0hYMuipHslLu4gItT3TDrKvH3aVa80T6CYPv4eOc=";
+    hash = "sha256-BpqTP4NBj9U2Sn50C7P3fVnZsAk16Vv0zp2jJrPQ/1I=";
   };
 
-  cargoHash = "sha256-Iy68RcNmS93F24EHv4ChTAobSUqO0r+m6Ie00rli3BE=";
+  cargoHash = "sha256-BnBT+XWRseltUhWW8kzwfzUPIM/VbPx1FQ7y7Rezz4o=";
 
   nativeBuildInputs = [
     pkg-config
@@ -46,6 +46,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # This is just a safeguard, the build shouldn't touch these files anyways
     echo "find . -path '*/plus/*' -type f ! -name Cargo.toml -exec truncate -s 0 {} +"
     find . -path '*/plus/*' -type f ! -name Cargo.toml -exec truncate -s 0 {} +
+
+    # The CLI's integration tests only exist with the "plus" feature, but their
+    # dev-dependency, bencher_api_tests, enables "plus" by default
+    substituteInPlace services/cli/Cargo.toml \
+      --replace-fail 'bencher_api_tests.workspace = true' ""
+    substituteInPlace services/cli/src/lib.rs \
+      --replace-fail $'#[cfg(test)]\nuse bencher_api_tests as _;' ""
   '';
 
   passthru.updateScript = nix-update-script { };
