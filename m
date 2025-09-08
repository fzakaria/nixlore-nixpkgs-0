From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] fix: typo
Date: Mon, 08 Sep 2025 09:46:50 +0000
Message-ID: <441161.patch.151198203646@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/15119820364646babacdd4bbb76e4c3a1b1d6768
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner_test.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab/runner_test.py b/nixos/tests/gitlab/runner_test.py
index aacba1f94c5f..6dd5b55ef639 100644
--- a/nixos/tests/gitlab/runner_test.py
+++ b/nixos/tests/gitlab/runner_test.py
@@ -105,7 +105,7 @@ def test_register_runner(name: str, tokenFile: str):
     # Push the token to the runner machine.
     print("==> Push runner token to machine.")
     tokenF = Path(out_dir, f"token-{r.name}.env")
-    with open("${runnerTokenTmpl}", "r") as f:
+    with open(nix.runner_token_env_file, "r") as f:
         tokenData = Template(f.read()).substitute({"token": r.token})
     with open(tokenF, "w") as w:
         w.write(tokenData)
