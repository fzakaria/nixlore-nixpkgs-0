From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2025.7 -> 2026.1
Date: Sun, 19 Apr 2026 06:07:27 +0000
Message-ID: <426555.r4135554428@nixpkgs.nixlore.dev>
In-Reply-To: <426555@nixpkgs.nixlore.dev>
References: <426555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426555#pullrequestreview-4135554428
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging as the tests are failing on latest master as well.
```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/master#ostree.passthru.tests.installedTests --print-out-paths
[1/18/19 built, 2 copied (3.5/3.5 MiB), 48.5 MiB DL] building vm-test-run-ostree-2025.7: machine # OT: Unlocking r[[1/18/19 built, 2 copied (3.5/3.5 MiB), 48.5 MiB DL] building vm-test-run-ostree-2025.7: machine # [  219.005357][1error: Cannot build '/nix/store/yk1f0xh655xqq2i9yxcnb36rnqxbgzyz-vm-test-run-ostree-2025.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/nksjz2ji51hfi3g7s8nl4rqd7bkwvj5q-vm-test-run-ostree-2025.7
       Last 25 log lines:
       > # OSTree-DEBUG: find_remotes_process_refs: Remote ‘remote0-copy’ lists ref ‘exampleos/x86_64/ref0’ mapping to commit ‘425134f7b63dea8c4202ca3d21842b4089b87673cb4ff8a101b194f5af1544f7’.
       > # OSTree-DEBUG: find_remotes_process_refs: Remote ‘remote0-copy’ lists ref ‘exampleos/x86_64/ref1’ mapping to commit ‘e4755988578e0b631fd6372091a1db519f5fec6cfa24a883b5f8aaf6f25b3f37’.
       > # OSTree-DEBUG: find_remotes_cb: Latest commit for ref (org.example.Collection0, exampleos/x86_64/ref0) across all remotes is ‘425134f7b63dea8c4202ca3d21842b4089b87673cb4ff8a101b194f5af1544f7’ with timestamp 2026-04-19T06:06:29Z.
       > # OSTree-DEBUG: find_remotes_cb: Latest commit for ref (org.example.Collection0, exampleos/x86_64/ref1) across all remotes is ‘e4755988578e0b631fd6372091a1db519f5fec6cfa24a883b5f8aaf6f25b3f37’ with timestamp 2026-04-19T06:06:29Z.
       > # OSTree-DEBUG: find_remotes_cb: Latest commit for ref (org.example.Collection1, exampleos/x86_64/ref1) is unknown due to failure to download metadata.
       > # OSTree-DEBUG: find_remotes_cb: Latest commit for ref (org.example.Collection1, exampleos/x86_64/ref2) across all remotes is ‘41df4b30f357bd5a280ba781b666d0a64b1091cb75aa20cb1fea3fd7c55fd9e4’ with timestamp 2026-04-19T06:06:29Z.
       > # OSTree-DEBUG: find_remotes_cb: Latest commit for ref (org.example.Collection2, exampleos/x86_64/ref3) is unknown due to failure to download metadata.
       > ok 4 /repo-finder-config/find-remotes
       > # End of repo-finder-config tests
       > PASS: libostree/test-repo-finder-config.test
       > SUMMARY: total=138; passed=134; skipped=0; failed=4; user=56.7s; system=47.2s; maxrss=403840
       > FAIL: libostree/test-admin-deploy-uboot.sh.test (Child process exited with code 127)
       > FAIL: libostree/test-admin-deploy-grub2.sh.test (Child process exited with code 127)
       > FAIL: libostree/test-admin-deploy-none.sh.test (Child process exited with code 127)
       > FAIL: libostree/test-admin-deploy-syslinux.sh.test (Child process exited with code 127)
       >
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 1, in <module>
       > !!!     machine.succeed(
       > !!! 
       > !!! RequestedAssertionFailed: command `gnome-desktop-testing-runner  -d '/nix/store/4fnaagfgz673b1ca940j4fc1llmxsm02-ostree-2025.7-installedTests/share'` failed (exit code 2)
       > cleanup
       > kill QemuMachine (pid 12)
       > machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
       > (finished: cleanup, in 0.26 seconds)
       For full logs, run:
         nix log /nix/store/yk1f0xh655xqq2i9yxcnb36rnqxbgzyz-vm-test-run-ostree-2025.7.drv
```
