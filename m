From: "Chuck Swanberg" <cswanberg@mad-swan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: preserve SSH_AUTH_SOCK in subprocess environment
Date: Sun, 15 Mar 2026 19:00:07 +0000
Message-ID: <500180.patch.87749218d5eb@nixpkgs.nixlore.dev>
In-Reply-To: <500180@nixpkgs.nixlore.dev>
References: <500180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500180/commits/87749218d5ebdd012c724ac23826d28cda606be7
X-GitHub-Login: afterthought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent environment refactoring in nixos-rebuild-ng introduced
_normalize_env which constructs a minimal environment (PATH only) for
subprocess.run calls. This strips SSH_AUTH_SOCK, breaking SSH agent
forwarding when nix-copy-closure runs during remote deployments.

Without SSH_AUTH_SOCK, the SSH client inside nix-copy-closure cannot
locate the forwarded agent socket, causing "Permission denied
(publickey)" errors on the second hop (e.g., when a machine deploys
to itself via --target-host).

Preserve SSH_AUTH_SOCK alongside PATH in _normalize_env so that SSH
agent forwarding continues to work for deployment operations.
---
 .../src/nixos_rebuild/process.py                |  2 +-
 .../nixos-rebuild-ng/src/tests/test_process.py  | 17 ++++++++++++++---
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 2a24eca5baad..0e3956a82b10 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -297,7 +297,7 @@ def _normalize_env(env: Mapping[str, EnvValue] | None) -> dict[str, EnvValue]:
     """
     Normalize env mapping, but preserve some environment variables by default.
     """
-    return {"PATH": PRESERVE_ENV, **(env or {})}
+    return {"PATH": PRESERVE_ENV, "SSH_AUTH_SOCK": PRESERVE_ENV, **(env or {})}
 
 
 def _resolve_env_local(env: dict[str, EnvValue]) -> dict[str, str]:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
index 9374e9d1620e..f22490e0dc51 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
@@ -27,6 +27,17 @@ def test_remote_shell_script() -> None:
     )
 
 
+def test_normalize_env_preserves_ssh_auth_sock() -> None:
+    """SSH_AUTH_SOCK must be preserved so that commands like nix-copy-closure
+    can use SSH agent forwarding for authentication."""
+    env = p._normalize_env(None)
+    assert env.get("SSH_AUTH_SOCK") is p.PRESERVE_ENV
+
+    # Explicit SSH_AUTH_SOCK value should not be overridden
+    env = p._normalize_env({"SSH_AUTH_SOCK": "/tmp/custom-agent"})
+    assert env["SSH_AUTH_SOCK"] == "/tmp/custom-agent"
+
+
 @patch.dict(p.os.environ, {"PATH": "/path/to/bin"}, clear=True)
 @patch("subprocess.run", autospec=True)
 def test_run_wrapper(mock_run: Any) -> None:
@@ -124,7 +135,7 @@ def test_run_wrapper(mock_run: Any) -> None:
             "--",
             "/bin/sh",
             "-c",
-            """'exec env -i PATH="${PATH-}" "$@"'""",
+            """'exec env -i PATH="${PATH-}" SSH_AUTH_SOCK="${SSH_AUTH_SOCK-}" "$@"'""",
             "sh",
             "test",
             "--with",
@@ -157,7 +168,7 @@ def test_run_wrapper(mock_run: Any) -> None:
             "--stdin",
             "/bin/sh",
             "-c",
-            """'exec env -i PATH="${PATH-}" FOO=bar "$@"'""",
+            """'exec env -i PATH="${PATH-}" SSH_AUTH_SOCK="${SSH_AUTH_SOCK-}" FOO=bar "$@"'""",
             "sh",
             "test",
             "--with",
@@ -289,7 +300,7 @@ def test_custom_sudo_args(mock_run: Any) -> None:
             "--args",
             "/bin/sh",
             "-c",
-            """'exec env -i PATH="${PATH-}" "$@"'""",
+            """'exec env -i PATH="${PATH-}" SSH_AUTH_SOCK="${SSH_AUTH_SOCK-}" "$@"'""",
             "sh",
             "test",
         ],
