From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Wed, 11 Mar 2026 11:18:41 +0000
Message-ID: <498801.c4038506669@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4038506669
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Seems like this doesn't fix the FIDO input, there must be another issue still.
> > 
> > 
> > Can you run `nixos-rebuild-ng` with `--debug` for me to understand where exactly it is asking for the FIDO input?
> 
> It's sudo that's using FIDO to authenticate. I can get you the logs later.

Using `--sudo` flag I suppose right? I found it really strange that #463029 is breaking the input since this part should still be done basically as before. It could be something related to the `journalctl` being run in background though.

If you want to try something, can you start `journalctl` after we call the `systemd-run`? Something like:

```diff
diff --git i/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py w/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 9d86c30d8d29..bb57c4b9a6e3 100644
--- i/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ w/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -711,17 +711,6 @@ def _run_action_with_systemd(
     sudo: bool,
 ) -> None:
     unique_unit_name = SYSTEMD_RUN_UNIT_PREFIX + "-" + uuid.uuid4().hex[:8]
-    journalctl = run_wrapper_bg(
-        [
-            "journalctl",
-            "-f",
-            f"--unit={unique_unit_name}",
-            "--output=cat",
-        ],
-        remote=target_host,
-        sudo=sudo,
-    )
-
     try:
         _run_action(
             action=action,
@@ -731,6 +720,17 @@ def _run_action_with_systemd(
             sudo=sudo,
             prefix=[*SYSTEMD_RUN_CMD_PREFIX, f"--unit={unique_unit_name}"],
         )
+
+        journalctl = run_wrapper_bg(
+            [
+                "journalctl",
+                "-f",
+                f"--unit={unique_unit_name}",
+                "--output=cat",
+            ],
+            remote=target_host,
+            sudo=sudo,
+        )
     except KeyboardInterrupt:
         run_wrapper(
             ["systemctl", "stop", unique_unit_name],
```
