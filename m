From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: disable test-jinja-py on SYCL
Date: Sun, 25 Oct 2026 08:26:02 +0000
Message-ID: <578672.patch.1218c99dcb8b@nixpkgs.nixlore.dev>
In-Reply-To: <578672@nixpkgs.nixlore.dev>
References: <578672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578672/commits/1218c99dcb8bf64e55a0b4f4cc0c453f3bea036e
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok Build with Grok 4.7 high (xAI)
Assisted-by: Grok Build with ISTA-DASLab/Qwen3.8-Flash-Next-GSQ-RCO-GGUF:IQ3_XXS xhigh (selfhost)
---
 pkgs/by-name/ll/llama-cpp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 99196b7a0d0c..8a8c332b6a64 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -262,6 +262,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "test-arg-parser"
     "test-thread-safety"
     "test-llama-context-model"
+  ]
+  # icpx DAZ/FTZ makes nlohmann treat 5e-324 as 0 and pass 0.0 to Python.
+  ++ optionals syclSupport [
+    "test-jinja-py"
   ];
 
   passthru.updateScript = ./update.sh;
