From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] llmfit: Skip tests that rely on system stuff
Date: Fri, 25 Sep 2026 22:18:07 +0000
Message-ID: <566987.patch.88d393ffbabd@nixpkgs.nixlore.dev>
In-Reply-To: <566987@nixpkgs.nixlore.dev>
References: <566987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566987/commits/88d393ffbabdccbd01acfa68fb9a624875c8fd7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ll/llmfit/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
index 8931125d0b1d..7afde4ba9bea 100644
--- a/pkgs/by-name/ll/llmfit/package.nix
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -26,6 +26,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  # These seem to rely on system state that we do not have inside nix builds
+  checkFlags = [
+    "--skip=json_apple_gpu_skips_successful_text_probe"
+    "--skip=json_apple_gpu_survives_failed_text_probe"
+    "--skip=text_probe_recovers_when_json_fails"
+  ];
+
   meta = {
     description = "TUI to find LLM models right sized for the system's RAM, CPU, and GPU";
     homepage = "https://github.com/AlexsJones/llmfit";
