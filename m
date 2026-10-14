From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: pass --no-check-sigs when copying over ssh-ng
Date: Wed, 14 Oct 2026 21:44:56 +0000
Message-ID: <574160.patch.e2cad8b9ce40@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160/commits/e2cad8b9ce401587a9661a4573976d14a7043904
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix copy` enforces the destination store's `require-sigs` setting, so
copying a closure to an `ssh-ng://` target fails with "cannot add path
'...' because it lacks a signature by a trusted key" unless the remote
user is trusted or the paths are signed. `nix-copy-closure`, which the
plain `ssh` transport uses, never performed this check.

Pass `--no-check-sigs` whenever one of the stores involved is `ssh-ng`,
restoring the plain `ssh` behaviour for remote `switch`/`boot`/`test`
over `ssh-ng://`.

The context behind this change is that Lix is removing the plain
transport `ssh://` for evolution reasons, see
https://lix.systems/blog/2026-10-13-lix-2.96-release/.
We still want nixos-rebuild-ng users to benefit from a seamless
experience with no additional friction.
---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 12 ++++++
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 38 +++++++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index fdc41a27f902..24ad9d2616be 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -218,11 +218,23 @@ def copy_closure(
         if to_host is not None:
             host_flags += ["--to", f"{to_host.store_type}://{to_host.host}"]
 
+        # `ssh-ng` copies go through the store protocol, where the destination
+        # `require-sigs` check applies. `nix-copy-closure`, which handles plain
+        # `ssh`, never checked signatures, so mirror that behaviour. Without
+        # this, this result in a very frustrating experience for ssh-ng users.
+        sig_flags = (
+            ["--no-check-sigs"]
+            if (to_host is not None and to_host.store_type == "ssh-ng")
+            or (from_host is not None and from_host.store_type == "ssh-ng")
+            else []
+        )
+
         run_wrapper(
             [
                 "nix",
                 *FLAKE_FLAGS,
                 "copy",
+                *sig_flags,
                 *dict_to_flags(copy_flags),
                 *host_flags,
                 closure,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 70ef43b44c9c..6b5114eebcc0 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -255,6 +255,7 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
                 "--extra-experimental-features",
                 "nix-command flakes",
                 "copy",
+                "--no-check-sigs",
                 "--to",
                 "ssh-ng://user@target.host",
                 closure,
@@ -262,6 +263,24 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
             append_local_env={"NIX_SSHOPTS": " ".join(p.SSH_DEFAULT_OPTS)},
         )
 
+    with patch(get_qualified_name(n.run_wrapper, n), autospec=True) as mock_run:
+        n.copy_closure(closure, target_host, target_host_ng)
+        mock_run.assert_called_with(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "copy",
+                "--no-check-sigs",
+                "--from",
+                "ssh-ng://user@target.host",
+                "--to",
+                "ssh://user@target.host",
+                closure,
+            ],
+            append_local_env={"NIX_SSHOPTS": " ".join(p.SSH_DEFAULT_OPTS)},
+        )
+
     monkeypatch.setenv("NIX_SSHOPTS", "--ssh build-opt")
     with patch(get_qualified_name(n.run_wrapper, n), autospec=True) as mock_run:
         n.copy_closure(closure, None, build_host, {"copy_flag": True})
@@ -303,6 +322,25 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
             append_local_env=env,
         )
 
+    with patch(get_qualified_name(n.run_wrapper, n), autospec=True) as mock_run:
+        n.copy_closure(closure, target_host_ng, build_host, {"copy_flag": True})
+        mock_run.assert_called_with(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "copy",
+                "--no-check-sigs",
+                "--copy-flag",
+                "--from",
+                "ssh://user@build.host",
+                "--to",
+                "ssh-ng://user@target.host",
+                closure,
+            ],
+            append_local_env=env,
+        )
+
 
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
 def test_edit(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) -> None:
