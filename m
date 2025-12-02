From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 1.0.2 -> 1.1.0
Date: Tue, 02 Dec 2025 11:52:27 +0000
Message-ID: <460655.rc2580846281@nixpkgs.nixlore.dev>
In-Reply-To: <460655.patch.e3bfbc18b1a6@nixpkgs.nixlore.dev>
References: <460655@nixpkgs.nixlore.dev> <460655.patch.e3bfbc18b1a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460655#discussion_r2580846281
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix

Please also add `udevadm` to path. `strace -f -e execve env PATH= ./results/mission-center-x86_64-linux/bin/missioncenter` shows:

```
[pid 386629] execve("udevadm", ["udevadm", "info", "-q", "property", "-p", "/sys/devices/virtual/dmi/id"], 0x55dd11911f60 /* 138 vars */) = -1 ENOENT (No such file or directory)
[pid 386629] +++ exited with 127 +++
[pid 386613] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=386629, si_uid=1000, si_status=127, si_utime=0, si_stime=0} ---
[2025-12-02T11:52:05Z ERROR magpie_platform_linux::memory] Failed to read memory device information, host command execution failed: Os { code: 2, kind: NotFound, message: "No such file or directory" }
```
