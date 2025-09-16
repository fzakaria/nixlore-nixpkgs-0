From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test `nixosTests.podman`: sleep: command not found
Date: Tue, 16 Sep 2025 13:00:39 +0000
Message-ID: <443423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443423
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running the podman NixOS test (in a nixpkgs checkout on Arch), there is a moment where the console is spammed with

```
rootless # [  238.585160] sh[9615]: /bin/sh: line 1: sleep: command not found
rootless # [  238.601674] sh[9616]: inactive
rootless # [  238.605276] sh[9617]: /bin/sh: line 1: sleep: command not found
rootless # [  238.624374] sh[9618]: inactive
```

ending in 
```
rootless # [  239.181392] systemd[892]: podman-user-wait-network-online.service: start operation timed out. Terminating.
rootless # [  239.187556] systemd[892]: podman-user-wait-network-online.service: Main process exited, code=killed, status=15/TERM
rootless # [  239.190816] systemd[892]: podman-user-wait-network-online.service: Failed with result 'timeout'.
rootless # [  239.193556] systemd[892]: Failed to start Wait for system level network-online.target as user..
```

The test still succeeds, but it does not feel right. 

It occurs in the last subtest at `rootless.systemctl("start quadlet", "alice")`

I've attached a run log (occurence is right before the end): [test-run.txt](https://github.com/user-attachments/files/22363189/test-run.txt)

Maintainer Ping: @saschagrunert @vdemeester

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443423
