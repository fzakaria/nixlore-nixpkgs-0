From: "agentelement" <agentelement@agentelement.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] llama-cpp: remove required models or modelsDir assertion
Date: Tue, 06 Jan 2026 23:34:17 +0000
Message-ID: <477593.patch.653f976dd45a@nixpkgs.nixlore.dev>
In-Reply-To: <477593@nixpkgs.nixlore.dev>
References: <477593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477593/commits/653f976dd45a98abceb5ad4940579f59fc93ecaa
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/llama-cpp.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index 2bfd36459ba4..65ed2880b0b2 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -69,14 +69,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    # Enforce that either model or modelDir is set
-    assertions = [
-      {
-        assertion = cfg.model != null || cfg.modelsDir != null;
-        message = "services.llama-cpp: Either 'model' or 'modelDir' must be set.";
-      }
-    ];
-
     systemd.services.llama-cpp = {
       description = "LLaMA C++ server";
       after = [ "network.target" ];
