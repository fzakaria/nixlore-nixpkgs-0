From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reader: using `finalAttrs`
Date: Fri, 05 Sep 2025 14:16:22 +0000
Message-ID: <440433.patch.f0e742f3926e@nixpkgs.nixlore.dev>
In-Reply-To: <440433@nixpkgs.nixlore.dev>
References: <440433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440433/commits/f0e742f3926e2eb6386364a715da5f3b76285fa9
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reader/package.nix | 39 ++++++++++++++----------------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
index decd816d28a4..4dfe73781199 100644
--- a/pkgs/by-name/re/reader/package.nix
+++ b/pkgs/by-name/re/reader/package.nix
@@ -3,28 +3,25 @@
   fetchFromGitHub,
   buildGoModule,
 }:
-let
-  self = buildGoModule {
-    pname = "reader";
-    version = "0.5.0";
+buildGoModule (finalAttrs: {
+  pname = "reader";
+  version = "0.5.0";
 
-    src = fetchFromGitHub {
-      owner = "mrusme";
-      repo = "reader";
-      tag = "v${self.version}";
-      hash = "sha256-qu48ikqm4EmoeL9j67tGkX3EFBd1JdrLWhhmoElCoJY=";
-    };
+  src = fetchFromGitHub {
+    owner = "mrusme";
+    repo = "reader";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qu48ikqm4EmoeL9j67tGkX3EFBd1JdrLWhhmoElCoJY=";
+  };
 
-    vendorHash = "sha256-8IjN7hm5Rg9ItkxE9pbnkVr5t+tG95W9vvXyGaWmEIA=";
+  vendorHash = "sha256-8IjN7hm5Rg9ItkxE9pbnkVr5t+tG95W9vvXyGaWmEIA=";
 
-    meta = {
-      description = "Lightweight tool offering better readability of web pages on the CLI";
-      homepage = "https://github.com/mrusme/reader";
-      changelog = "https://github.com/mrusme/reader/releases";
-      license = lib.licenses.gpl3Plus;
-      maintainers = with lib.maintainers; [ theobori ];
-      mainProgram = "reader";
-    };
+  meta = {
+    description = "Lightweight tool offering better readability of web pages on the CLI";
+    homepage = "https://github.com/mrusme/reader";
+    changelog = "https://github.com/mrusme/reader/releases";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ theobori ];
+    mainProgram = "reader";
   };
-in
-self
+})
