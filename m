From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sun, 29 Mar 2026 14:38:59 +0000
Message-ID: <489883.c4150288051@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4150288051
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you can see that `pkexec` causes the popup to appear only when TUN-mode is turning-off, for some reason this does not apply to turn-on:

[Screencast_20260329_172103.webm](https://github.com/user-attachments/assets/0ca76428-8f4f-48cd-bb36-3eb869934791)

I waited after turning it on to make sure it wasn't a delayed power-on popup.

As far as I understand, what patches and service do is:

1. Set `setuid` or capability for `ThroneCore`
2. ThroneCore: Add a capability check along with root privileges so that `ThroneCore` doesn't mistakenly assume it hasn't sufficient permissions
3. Throne GUI: Update the path to `ThroneCore`
4. Throne GUI: Insert a placeholder message to prevent `chmod`, as this is discouraged in NixOS

Apparently, some step in the list is broken when `programs.throne.tunMode.setuid = false`.

When `programs.throne.tunMode.setuid = true`, the permissions prompt doesn't appear for me.

UPD: 1. step is correct

```
$  getcap /run/wrappers/bin/ThroneCore
/run/wrappers/bin/ThroneCore cap_dac_read_search,cap_setpcap,cap_net_bind_service,cap_net_admin,cap_net_raw,cap_sys_ptrace=ep

$ stat /run/wrappers/bin/ThroneCore
  File: /run/wrappers/bin/ThroneCore
  Size: 70712     	Blocks: 144        IO Block: 4096   regular file
Device: 0,45	Inode: 35          Links: 1
Access: (0511/-r-x--x--x)  Uid: (    0/    root)   Gid: (    0/    root)
```
