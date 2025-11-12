From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulletty: 0.1.9 -> 0.2.0
Date: Wed, 12 Nov 2025 18:35:02 +0000
Message-ID: <461006.patch.2194385ba9d8@nixpkgs.nixlore.dev>
In-Reply-To: <461006@nixpkgs.nixlore.dev>
References: <461006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461006/commits/2194385ba9d8e0c2201866fce82c7d4ef63e0b63
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulletty/package.nix          | 38 ++++++++++++-------
 .../bu/bulletty/remove-rustfmt-exec.patch     | 14 +++++++
 2 files changed, 39 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/bu/bulletty/remove-rustfmt-exec.patch

diff --git a/pkgs/by-name/bu/bulletty/package.nix b/pkgs/by-name/bu/bulletty/package.nix
index 9251f04ed060..a8d20c579b7d 100644
--- a/pkgs/by-name/bu/bulletty/package.nix
+++ b/pkgs/by-name/bu/bulletty/package.nix
@@ -1,38 +1,50 @@
 {
   lib,
-  pkgs,
-  fetchFromGitHub,
   rustPlatform,
-  nix-update-script,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bulletty";
-  version = "0.1.9";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "CrociDB";
     repo = "bulletty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fNMUdZ5WoDUVShiKl4pitkcOlHYTKXUVfiAHVqpdWmo=";
+    hash = "sha256-HX5J00Y7nkBwLIOEoc9jRtv9xObeWrWpHhYBQUOUVKA=";
   };
 
-  cargoHash = "sha256-ZdJtFPEjPDQSUEtdPv3uIH44wa6mGPzm/KRp5VTOb1Y=";
-
-  # perl is required for bulletty package build for openssl
-  nativeBuildInputs = with pkgs; [
-    perl
+  patches = [
+    # Add patch that disables rustfmt to prevent compile time crashes
+    ./remove-rustfmt-exec.patch
   ];
 
-  doInstallCheck = true;
+  cargoHash = "sha256-WIEbZIWdIGWiwi6918MVFu++aZ2oWJTF4AUSTpKRZvQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  env.OPENSSL_NO_VENDOR = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "bulletty is a feed reader for the terminal";
-    homepage = "https://bulletty.croci.dev/";
+    description = "Terminal UI RSS/ATOM feed reader";
+    homepage = "https://bulletty.croci.dev";
+    changelog = "https://github.com/CrociDB/bulletty/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.FKouhai ];
+    mainProgram = "bulletty";
   };
 })
diff --git a/pkgs/by-name/bu/bulletty/remove-rustfmt-exec.patch b/pkgs/by-name/bu/bulletty/remove-rustfmt-exec.patch
new file mode 100644
index 000000000000..27f764046738
--- /dev/null
+++ b/pkgs/by-name/bu/bulletty/remove-rustfmt-exec.patch
@@ -0,0 +1,14 @@
+diff --git a/build.rs b/build.rs
+index cb8d19a..f6dc5dc 100644
+--- a/build.rs
++++ b/build.rs
+@@ -103,9 +103,4 @@ fn embed_themes() {
+         writeln!(out, "    m").unwrap();
+         writeln!(out, "}}").unwrap();
+     }
+-
+-    std::process::Command::new("rustfmt")
+-        .arg(out_path)
+-        .status()
+-        .expect("Failed to run rustfmt");
+ }
