From: "Erik Alonso" <erikeah@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kak-tree-sitter-unwrapped: 3.1.3 -> 3.2.0
Date: Tue, 14 Apr 2026 13:57:05 +0000
Message-ID: <509981.patch.a28a00c85ec9@nixpkgs.nixlore.dev>
In-Reply-To: <509981@nixpkgs.nixlore.dev>
References: <509981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509981/commits/a28a00c85ec98c0f7fbf57a0fc4512b8041b7ef7
X-GitHub-Login: erikeah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ka/kak-tree-sitter-unwrapped/package.nix   | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix b/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
index 7af8ae4e9ec4..06810d2a2a96 100644
--- a/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
+++ b/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
@@ -9,19 +9,24 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kak-tree-sitter-unwrapped";
-  version = "3.1.3";
+  version = "3.2.0";
 
   src = fetchFromSourcehut {
     owner = "~hadronized";
     repo = "kak-tree-sitter";
     rev = "kak-tree-sitter-v${finalAttrs.version}";
-    hash = "sha256-PGQlL7HuZRE2WGGAQr7VBfKt5NvuaIUiYNX9qhpJWK4=";
+    hash = "sha256-8J6bqQkeDfJOyd9WusT+H35J6AMVcCIEr0BCrwGKVXI=";
   };
 
-  cargoHash = "sha256-ink1qZD/ujLi/PlJRej5rByBka5a6pPVMP+Y1YlTE1c=";
+  cargoHash = "sha256-rEF2BaadWuM0OtesiXV3IZ8bRpcpdRekUnvBAWM7Dwc=";
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^kak-tree-sitter-v(.*)$"
+      ];
+    };
     tests.version = testers.testVersion { package = kak-tree-sitter-unwrapped; };
   };
 
@@ -30,6 +35,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Server that interfaces tree-sitter with kakoune";
     mainProgram = "kak-tree-sitter";
     license = with lib.licenses; [ bsd3 ];
-    maintainers = with lib.maintainers; [ lelgenio ];
+    maintainers = with lib.maintainers; [
+      erikeah
+      lelgenio
+    ];
   };
 })
