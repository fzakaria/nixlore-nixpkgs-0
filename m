From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: replace copy_from_vm -> copy_from_machine
Date: Mon, 27 Jul 2026 12:13:18 +0000
Message-ID: <546280.patch.20dfd7ba1556@nixpkgs.nixlore.dev>
In-Reply-To: <546280@nixpkgs.nixlore.dev>
References: <546280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546280/commits/20dfd7ba1556201d99fbd1e8c9eb0acdd1b0a64a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/web-apps/goupile/default.nix |  2 +-
 pkgs/by-name/lo/local-ai/tests.nix       | 20 ++++++++++----------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/web-apps/goupile/default.nix b/nixos/tests/web-apps/goupile/default.nix
index 66134685aca3..f38606830871 100644
--- a/nixos/tests/web-apps/goupile/default.nix
+++ b/nixos/tests/web-apps/goupile/default.nix
@@ -114,7 +114,7 @@ in
           machine.succeed("run-goupile-test")
       finally:
           out_dir = os.environ.get("out", os.getcwd())
-          machine.copy_from_vm("/tmp/videos", out_dir)
+          machine.copy_from_machine("/tmp/videos", out_dir)
     '';
 
   # Debug interactively with:
diff --git a/pkgs/by-name/lo/local-ai/tests.nix b/pkgs/by-name/lo/local-ai/tests.nix
index ba8479582ca4..517a3d8208b8 100644
--- a/pkgs/by-name/lo/local-ai/tests.nix
+++ b/pkgs/by-name/lo/local-ai/tests.nix
@@ -50,7 +50,7 @@ in
         # check if following issue is still valid
         # https://github.com/mudler/LocalAI/issues/2207
         machine.succeed("${jq}/bin/jq --exit-status '.[] | select(.name == \"api_call\").metrics | debug | any(.labels.path == \"/metricsls\" and .count == \"1\")' metrics.json")
-        machine.copy_from_vm("metrics.json")
+        machine.copy_from_machine("metrics.json")
       '';
   };
 
@@ -101,11 +101,11 @@ in
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .data[].id == \"${model}\"' models.json")
 
               machine.succeed("curl -f http://localhost:${port}/embeddings --json @${writers.writeJSON "request.json" requests.request} --output embeddings.json")
-              machine.copy_from_vm("embeddings.json")
+              machine.copy_from_machine("embeddings.json")
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .model == \"${model}\"' embeddings.json")
 
               machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
-              machine.copy_from_vm("metrics.json")
+              machine.copy_from_machine("metrics.json")
             '';
         };
 
@@ -206,21 +206,21 @@ in
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .data[].id == \"${model}\"' models.json")
 
               machine.succeed("curl -f http://localhost:${port}/v1/chat/completions --json @${writers.writeJSON "request-chat-completions.json" requests.chat-completions} --output chat-completions.json")
-              machine.copy_from_vm("chat-completions.json")
+              machine.copy_from_machine("chat-completions.json")
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .object == \"chat.completion\"' chat-completions.json")
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .choices | first.message.content | split(\" \") | last | tonumber == 3' chat-completions.json")
 
               machine.succeed("curl -f http://localhost:${port}/v1/edits --json @${writers.writeJSON "request-edit-completions.json" requests.edit-completions} --output edit-completions.json")
-              machine.copy_from_vm("edit-completions.json")
+              machine.copy_from_machine("edit-completions.json")
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .object == \"edit\"' edit-completions.json")
               machine.succeed("${jq}/bin/jq --exit-status '.usage.completion_tokens | debug == ${toString requests.edit-completions.max_tokens}' edit-completions.json")
 
               machine.succeed("curl -f http://localhost:${port}/v1/completions --json @${writers.writeJSON "request-completions.json" requests.completions} --output completions.json")
-              machine.copy_from_vm("completions.json")
+              machine.copy_from_machine("completions.json")
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .object ==\"text_completion\"' completions.json")
 
               machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
-              machine.copy_from_vm("metrics.json")
+              machine.copy_from_machine("metrics.json")
             '';
         };
 
@@ -289,14 +289,14 @@ in
               machine.succeed("${jq}/bin/jq --exit-status 'debug' models.json")
 
               machine.succeed("curl -f http://localhost:${port}/tts --json @${writers.writeJSON "request.json" requests.request} --output out.wav")
-              machine.copy_from_vm("out.wav")
+              machine.copy_from_machine("out.wav")
 
               machine.succeed("curl -f http://localhost:${port}/v1/audio/transcriptions --header 'Content-Type: multipart/form-data' --form file=@out.wav --form model=${model-stt} --output transcription.json")
-              machine.copy_from_vm("transcription.json")
+              machine.copy_from_machine("transcription.json")
               machine.succeed("${jq}/bin/jq --exit-status 'debug | .segments | first.text == \"${requests.request.input}\"' transcription.json")
 
               machine.succeed("${prom2json}/bin/prom2json http://localhost:${port}/metrics > metrics.json")
-              machine.copy_from_vm("metrics.json")
+              machine.copy_from_machine("metrics.json")
             '';
         };
     }
