From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sqruff: 0.29.3 -> 0.32.0
Date: Sun, 11 Jan 2026 04:13:41 +0000
Message-ID: <478917.patch.097abfa0ca09@nixpkgs.nixlore.dev>
In-Reply-To: <478917@nixpkgs.nixlore.dev>
References: <478917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478917/commits/097abfa0ca09e60c0cbfaecbbf6c81753b732428
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqruff/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
index a9f3bd29dd16..e8783e40afd9 100644
--- a/pkgs/by-name/sq/sqruff/package.nix
+++ b/pkgs/by-name/sq/sqruff/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "sqruff";
-  version = "0.29.3";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "quarylabs";
     repo = "sqruff";
     tag = "v${version}";
-    hash = "sha256-bJmkHOACjdSXHE56okrIFERs1wK00XeyipdIFbRjIFI=";
+    hash = "sha256-/hMeYhiz2W1zu68LfZmmTK41nV5nJSLMZFQ4HKp0BSw=";
   };
 
-  cargoHash = "sha256-TxADMtapo6Pc4Z0MUkzkzUIrLnGa1DdZFzfTq4buF4g=";
+  cargoHash = "sha256-ytPLhC9qOcdA09xcQGwtUXUaD9QXn0bjyzgT4I/4xjw=";
 
   # Disable the `python` feature which doesn't work on Nix yet
   buildNoDefaultFeatures = true;
@@ -28,14 +28,17 @@ rustPlatform.buildRustPackage rec {
     substituteInPlace \
       crates/cli/tests/config_not_found.rs \
       crates/cli/tests/configure_rule.rs \
+      crates/cli/tests/dialect_override.rs \
       crates/cli/tests/fix_parse_errors.rs \
       crates/cli/tests/fix_return_code.rs \
+      crates/cli/tests/ignore_data_directory.rs \
+      crates/cli/tests/verbose_logging_ignore.rs \
       crates/cli/tests/ui_github.rs \
       crates/cli/tests/ui_json.rs \
       crates/cli/tests/ui.rs \
       --replace-fail \
-      'sqruff_path.push(format!("../../target/{}/sqruff", profile));' \
-      'sqruff_path.push(format!("../../target/${stdenv.hostPlatform.rust.cargoShortTarget}/{}/sqruff", profile));'
+      '"../../target/{}/sqruff"' \
+      '"../../target/${stdenv.hostPlatform.rust.cargoShortTarget}/{}/sqruff"'
   '';
 
   nativeCheckInputs = [ versionCheckHook ];
