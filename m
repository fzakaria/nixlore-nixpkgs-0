From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nu-lint: 1.3.0 -> 1.9.1
Date: Sun, 25 Oct 2026 18:01:40 +0000
Message-ID: <578923.patch.fff213ad5c33@nixpkgs.nixlore.dev>
In-Reply-To: <578923@nixpkgs.nixlore.dev>
References: <578923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578923/commits/fff213ad5c332a990a98b510217ac13e0c769be1
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Claude-Session: https://claude.ai/code/session_01D8dLLhixGD8V5PwJWmHJzj
---
 pkgs/by-name/nu/nu-lint/package.nix | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/nu/nu-lint/package.nix b/pkgs/by-name/nu/nu-lint/package.nix
index 40f8eae44a61..6f96405f8e26 100644
--- a/pkgs/by-name/nu/nu-lint/package.nix
+++ b/pkgs/by-name/nu/nu-lint/package.nix
@@ -5,28 +5,40 @@
   nix-update-script,
   versionCheckHook,
   stdenvNoCC,
+  pkg-config,
+  libgit2,
+  sqlite,
+  zlib,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu-lint";
-  version = "1.3.0";
+  version = "1.9.1";
 
   src = fetchFromCodeberg {
     owner = "wvhulle";
     repo = "nu-lint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QkOJFjqZtAo4GqZ/khbx0MZQDB0Hh8S3H9r4ln5AxqM=";
+    hash = "sha256-H3zGDJ/9LyzwFkl9X+36SfKHSliIQxiajl2LHwXpEc0=";
   };
 
-  cargoHash = "sha256-FA9C7Li4wtXvI8+jDTmdFjqsop6cvGNPByRpOfvQPzw=";
+  cargoHash = "sha256-ILoFnyq1j6kY2YUGuuk+rVVYc6GZr+qlgebEw7RXfA0=";
 
-  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
     # Avoids "couldn't find any valid shared libraries matching: ['libclang.dylib']" error on darwin in sandbox mode.
     rustPlatform.bindgenHook
   ];
 
+  buildInputs = [
+    libgit2
+    sqlite
+    zlib
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
-  # NOTE: Disabled for version 0.1.1 outputs "0.1.0" when run `nu-lint --version` is run
-  doInstallCheck = false;
+  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
@@ -34,7 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Linter for the Nu shell scripting language";
     homepage = "https://codeberg.org/wvhulle/nu-lint";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kpbaks ];
+    maintainers = with lib.maintainers; [
+      kpbaks
+      wvhulle
+    ];
     platforms = lib.platforms.all;
     mainProgram = "nu-lint";
   };
