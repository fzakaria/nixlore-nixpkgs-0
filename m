From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaction: 2.3.0 -> 2.3.1; reaction-plugin-nftables: init
Date: Tue, 05 May 2026 22:57:04 +0000
Message-ID: <516622.c4383754392@nixpkgs.nixlore.dev>
In-Reply-To: <516622@nixpkgs.nixlore.dev>
References: <516622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516622#issuecomment-4383754392
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, works now. But restoring bans into the nftables set is super expensive.

https://github.com/user-attachments/assets/4360d7da-a83a-403a-afce-d720fd2fba2b

2C/4G Hetzner Cloud, Linux 6.12.83, nft 1.1.5
```
May 05 22:47:39 juno systemd[1]: Started A daemon that scans program outputs for repeated patterns, and takes action..
May 05 22:58:37 juno systemd[1]: reaction.service: A process of this unit has been killed by the OOM killer.
May 05 22:58:38 juno systemd[1]: reaction.service: Main process exited, code=killed, status=9/KILL
May 05 22:58:38 juno systemd[1]: reaction.service: Killing process 462315 (journalctl) with signal SIGKILL.
May 05 22:58:38 juno systemd[1]: reaction.service: Failed with result 'oom-kill'.
May 05 22:58:38 juno systemd[1]: reaction.service: Consumed 3min 30.938s CPU time, 2.6G memory peak, 16.5G read from disk, 1G written to disk.
```
