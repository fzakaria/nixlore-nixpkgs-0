From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matterjs-server: too strict systemd isolation for pings
Date: Mon, 02 Nov 2026 15:23:45 +0000
Message-ID: <582072.c6580922519@nixpkgs.nixlore.dev>
In-Reply-To: <582072@nixpkgs.nixlore.dev>
References: <582072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582072#issuecomment-6580922519
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good that you asked. Apparently I didn't end up testing that after I added iputils after some stracing. Seems like `CAP_NET_RAW` isn't needed after all... Dropping the `AmbientCapabilities=` works.
But without `capset` and `setuid` in the syscall filter ping dies with SIGSYS. Same thing with `capset`, but without `setuid`, so I think both of those are probably needed (or ping needs to be held differently perhaps).

Output of `strace --follow-forks --decode-pids=comm --decode-fds=path,socket --attach=<matterjs-server-pid>`:
```strace
--- snip ---
[pid 41997<ping>] prctl(PR_CAPBSET_READ, CAP_MAC_OVERRIDE) = 0
[pid 41997<ping>] prctl(PR_CAPBSET_READ, 0x30 /* CAP_??? */) = -1 EINVAL (Invalid argument)
[pid 41997<ping>] prctl(PR_CAPBSET_READ, CAP_CHECKPOINT_RESTORE) = 0
[pid 41997<ping>] prctl(PR_CAPBSET_READ, 0x2c /* CAP_??? */) = -1 EINVAL (Invalid argument)
[pid 41997<ping>] prctl(PR_CAPBSET_READ, 0x2a /* CAP_??? */) = -1 EINVAL (Invalid argument)
[pid 41997<ping>] prctl(PR_CAPBSET_READ, 0x29 /* CAP_??? */) = -1 EINVAL (Invalid argument)
--- snip ---
[pid 41997<ping>] capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, NULL) = 0
[pid 41997<ping>] capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, {effective=0, permitted=0, inheritable=0}) = 0
[pid 41997<ping>] capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, NULL) = 0
[pid 41997<ping>] capset({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, {effective=0, permitted=0, inheritable=0}) = 0
[pid 41997<ping>] prctl(PR_SET_KEEPCAPS, 1) = 0
[pid 41997<ping>] getuid()              = 65185
[pid 41997<ping>] setuid(65185)         = 0
[pid 41997<ping>] prctl(PR_SET_KEEPCAPS, 0) = 0
[pid 41997<ping>] getuid()              = 65185
--- snip ---
[pid 41997<ping>] capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, NULL) = 0
[pid 41997<ping>] capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, {effective=0, permitted=0, inheritable=0}) = 0
--- snip ---
[pid 41997<ping>] capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, NULL) = 0
[pid 41997<ping>] capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, {effective=0, permitted=0, inheritable=0}) = 0
--- snip ---
[pid 41997<ping>] capget({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, NULL) = 0
[pid 41997<ping>] capset({version=_LINUX_CAPABILITY_VERSION_3, pid=0}, {effective=0, permitted=0, inheritable=0}) = 0
--- snip ---
```
I've now arrived at:
```nix
{ 
 systemd.services."matterjs-server" = {
    path = [ pkgs.iputils ];
    serviceConfig = {
      CapabilityBoundingSet = "";
      SystemCallFilter = "capset setuid"; # upstream service removes @privileged, needed for ping, without actually needing more capabilities
    };
  };
}
```
