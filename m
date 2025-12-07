From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: incus-agent static builds with interpreter unusable on non-nix Linux VMs
Date: Sun, 07 Dec 2025 13:56:02 +0000
Message-ID: <468512.c3622112611@nixpkgs.nixlore.dev>
In-Reply-To: <468512@nixpkgs.nixlore.dev>
References: <468512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468512#issuecomment-3622112611
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you running patchelf on the binary? These are not dynamically linked binaries and thus do not need patchelf run against them.

```
𑁱 ldd /nix/store/4cxqnq9ayidrdlcrgmbbvjzxqpg13y8i-incus-6.19.1/share/agent/*
/nix/store/4cxqnq9ayidrdlcrgmbbvjzxqpg13y8i-incus-6.19.1/share/agent/incus-agent.linux.i686:
        not a dynamic executable
/nix/store/4cxqnq9ayidrdlcrgmbbvjzxqpg13y8i-incus-6.19.1/share/agent/incus-agent.linux.x86_64:
        not a dynamic executable
/nix/store/4cxqnq9ayidrdlcrgmbbvjzxqpg13y8i-incus-6.19.1/share/agent/incus-agent.windows.i686:
        not a dynamic executable
/nix/store/4cxqnq9ayidrdlcrgmbbvjzxqpg13y8i-incus-6.19.1/share/agent/incus-agent.windows.x86_64:
        not a dynamic executable
```

Launching another distro, e.g. ubuntu, successfully connects to the agent.

```
𑁱 incus launch images:ubuntu/24.04 --ephemeral --vm -c limits.cpu=8 -c limits.memory=8GB
Launching the instance
Instance name is: wired-impala

𑁱 incus list wired-impala
+--------------+---------+------------------------+-------------------------------------------------+-----------------------------+-----------+
|     NAME     |  STATE  |          IPV4          |                      IPV6                       |            TYPE             | SNAPSHOTS |
+--------------+---------+------------------------+-------------------------------------------------+-----------------------------+-----------+
| wired-impala | RUNNING | 10.143.96.143 (enp5s0) | fd42:31fa:a167:90b:1266:6aff:fe50:67a5 (enp5s0) | VIRTUAL-MACHINE (EPHEMERAL) | 0         |
+--------------+---------+------------------------+-------------------------------------------------+-----------------------------+-----------+

𑁱 incus shell wired-impala
root@wired-impala:~# ps -ef | grep incus
root         430       1  0 13:56 ?        00:00:00 /run/incus_agent/incus-agent
root         585     575  0 13:57 pts/0    00:00:00 grep --color=auto incus
root@wired-impala:~# ldd /run/incus_agent/incus-agent
        not a dynamic executable
root@wired-impala:~# logout
```
