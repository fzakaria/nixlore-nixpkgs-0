From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/vlm-screenshot-question: fix llama-cpp binary path
Date: Sun, 23 Aug 2026 10:20:06 +0000
Message-ID: <555707.patch.c5d491c03b7a@nixpkgs.nixlore.dev>
In-Reply-To: <555707@nixpkgs.nixlore.dev>
References: <555707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555707/commits/c5d491c03b7ac6d726afe80f14b4f6416c6fd73d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vlm-screenshot-question.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/vlm-screenshot-question.nix b/nixos/tests/vlm-screenshot-question.nix
index 9009f4a21d84..bc7363c92469 100644
--- a/nixos/tests/vlm-screenshot-question.nix
+++ b/nixos/tests/vlm-screenshot-question.nix
@@ -60,7 +60,7 @@ let
         vlm_start = time.time()
         result = subprocess.run(
             [
-                "${lib.getExe llama-cpp}",
+                "${lib.getExe' llama-cpp "llama-cli"}",
                 "--single-turn", "--no-display-prompt", "--log-verbosity", "0", "--jinja",
                 "--simple-io",  # disables the spinner whose backspace chars would corrupt captured output
                 "--reasoning", "off", "--temp", "0",
