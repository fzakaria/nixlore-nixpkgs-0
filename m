From: "Jademalo" <386846+Jademalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pay-respects: fix modules not building and strip api keys
Date: Tue, 31 Mar 2026 01:27:27 +0000
Message-ID: <505155.patch.80d7a8f4b5cc@nixpkgs.nixlore.dev>
In-Reply-To: <505155@nixpkgs.nixlore.dev>
References: <505155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505155/commits/80d7a8f4b5cca9d163bee2786117d1e4dd030f99
X-GitHub-Login: Jademalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pay-respects/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
index c5fde5b4aaf9..197d964065f0 100644
--- a/pkgs/by-name/pa/pay-respects/package.nix
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -17,6 +17,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-dCZGPIipSotcA7DT3VvTCYq8+DxWHi5cp/fwh/44Jwc=";
 
+  env = {
+    _DEF_PR_AI_API_KEY = "";
+    _DEF_PR_AI_URL = "";
+    _DEF_PR_AI_MODEL = "";
+  };
+
+  cargoBuildFlags = [
+    "-p pay-respects"
+    "-p pay-respects-module-runtime-rules"
+    "-p pay-respects-module-request-ai"
+  ];
+  cargoTestFlags = [
+    "-p pay-respects"
+    "-p pay-respects-module-runtime-rules"
+    "-p pay-respects-module-request-ai"
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
