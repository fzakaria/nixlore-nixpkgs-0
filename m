From: "agentelement" <agentelement@agentelement.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] llama-cpp: make models and modelsDir default null
Date: Tue, 06 Jan 2026 23:34:15 +0000
Message-ID: <477593.patch.b84fe8afc261@nixpkgs.nixlore.dev>
In-Reply-To: <477593@nixpkgs.nixlore.dev>
References: <477593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477593/commits/b84fe8afc261cf98e7019fedd6a9169e83bd87e4
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/llama-cpp.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index 82c92f99afd6..6da2017f65fd 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -22,12 +22,14 @@ in
         type = lib.types.nullOr lib.types.path;
         example = "/models/mistral-instruct-7b/ggml-model-q4_0.gguf";
         description = "Model path.";
+        default = null;
       };
 
       modelsDir = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         example = "/models/";
         description = "Models directory.";
+        default = null;
       };
 
       extraFlags = lib.mkOption {
