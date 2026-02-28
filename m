From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 17:30:36 +0000
Message-ID: <478109.r3870485825@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#pullrequestreview-3870485825
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting back to the cgroup topic: I'm sorry, the information that the build actually failed was wrong, the error got ignored and I was just dumb and forgot to add the needed `--sandbox-paths` option.

That being said, I still dug a little deeper:

running `ps aux` after the test-driver in `run.nix` gives me results like this on this branch:
```
USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root           1  1.2  0.0   4476  3096 ?        Ss   16:13   0:00 bash -e /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
root          21  1.4  0.0  21344 15896 ?        R    16:13   0:00 /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13 /nix/store/nhq4i3j10fc3lxwdcif46ldqx4grisx8-run-nspawn-1.0/bin/.run-nspawn-wrapped --cmdline-json=[] --container-name=c12 --init=/nix/store/0c2bwzqamv24a2h99mapz6i22232px52-nixos-system-c12-test/init --interfaces-json=[{"assignIP":true,"name":"eth1","vlan":1},{"assignIP":true,"name":"eth2","vlan":2}] --root-dir=./c12-root --private-network --machine=c12 --bind-ro=/nix/store:/nix/store --private-users=no --bind=/proc:/run/host/proc --bind=/sys:/run/host/sys --keep-unit --register=no --notify-ready=yes
root          58  0.0  0.0      0     0 ?        Z    16:13   0:00 [systemd-nspawn] <defunct>
root         772  0.0  0.0   7460  3172 ?        R    16:13   0:00 /nix/store/lsr86qpxgwisc7wapnrybzqwsafhb2wl-procps-4.0.4/bin/ps aux
root         773  0.0  0.0   5708  1816 ?        S    16:13   0:00 cat
```
But even when hacking some Bash to await termination of all systemd-nspawn processes in `run.nix` after running the test-driver, the error persists for me.
Ultimately the problem seems to be that there are two left-over cgroupos (`/sys/fs/cgroup/supervisor` & `/sys/fs/cgroup/payload`[1]).

The EBUSY from `error (ignored): error: deleting cgroup 'nix-build@x0y1rw7vv3kxs8mf3bh8ilngi9p357sm-872415232' at '"/sys/fs/cgroup/lix.slice/lix-build.slice/nix-daemon@286-41-303716_303717-1000.service/nix-build@x0y1rw7vv3kxs8mf3bh8ilngi9p357sm-872415232"': Device or resource busy
` comes from `rmdir`ing the build's cgroup directory. According to the kernel docs[2] this is what you get when doing said `rmdir` and processes or cgroups (I believe th3e latter to be the case given `supervisor` and `payload`) are left over.

And indeed, the minimal reproducer for that problem is
```
nix-build -E 'with import ./. {}; runCommand "foo" { requiredSystemFeatures = ["uid-range"]
; nativeBuildInputs = [ util-linux ]; } "mount -t cgroup2 none /sys/fs/cgroup; mkdir -p /sys/fs/cgroup/demo; touch $out"' --builders ''
```
cc @RaitoBezarius

EDIT: also opened https://git.lix.systems/lix-project/lix/issues/1143. My gut-feeling is that any Nix implementation should clean up everything left over from a build without failing.

[1] if I read https://github.com/systemd/systemd/blob/main/src/nspawn/nspawn-cgroup.c#L48 right, both come from nspawn
[2] https://docs.kernel.org/admin-guide/cgroup-v1/cgroups.html#basic-usage
