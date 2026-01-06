From: "agentelement" <agentelement@agentelement.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] llama-cpp: run nix fmt
Date: Tue, 06 Jan 2026 23:34:16 +0000
Message-ID: <477593.patch.f7f3858a24ea@nixpkgs.nixlore.dev>
In-Reply-To: <477593@nixpkgs.nixlore.dev>
References: <477593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477593/commits/f7f3858a24eaf260741d04d697a0b36c9bacd865
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/llama-cpp.nix | 28 +++++++++++++++--------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index 6da2017f65fd..2bfd36459ba4 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -85,15 +85,25 @@ in
       serviceConfig = {
         Type = "idle";
         KillSignal = "SIGINT";
-        ExecStart = let
-          args = [
-            "--host" cfg.host
-            "--port" (toString cfg.port)
-          ]
-          ++ lib.optionals (cfg.model != null) [ "-m" cfg.model ]
-          ++ lib.optionals (cfg.modelsDir != null) [ "--models-dir" cfg.modelsDir ]
-          ++ cfg.extraFlags;
-        in "${cfg.package}/bin/llama-server ${utils.escapeSystemdExecArgs args}";
+        ExecStart =
+          let
+            args = [
+              "--host"
+              cfg.host
+              "--port"
+              (toString cfg.port)
+            ]
+            ++ lib.optionals (cfg.model != null) [
+              "-m"
+              cfg.model
+            ]
+            ++ lib.optionals (cfg.modelsDir != null) [
+              "--models-dir"
+              cfg.modelsDir
+            ]
+            ++ cfg.extraFlags;
+          in
+          "${cfg.package}/bin/llama-server ${utils.escapeSystemdExecArgs args}";
         Restart = "on-failure";
         RestartSec = 300;
 
