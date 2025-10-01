From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/slurm: different PlugStackConfig on different architectures
Date: Wed, 01 Oct 2025 10:56:56 +0000
Message-ID: <447698.c3355785078@nixpkgs.nixlore.dev>
In-Reply-To: <447698@nixpkgs.nixlore.dev>
References: <447698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447698#issuecomment-3355785078
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will debug the issue further and report back.

--------------------

> Does `slurmd` refuse to start?

It does start. But all the nodes are in invalid state:
```c
❯ scontrol show config
HASH_VAL                = Different Ours=0x29288c28 Slurmctld=0xe3408b40

❯ sinfo
PARTITION AVAIL  TIMELIMIT  NODES  STATE NODELIST
debug*       up   infinite      2  inval s01,vm-oracle-aarch64
```
Both configs are identical except the nix store hash, but plugstack.conf file content is identical; empty.
```python
ClusterName=nixos-slurm
StateSaveLocation=/var/spool/slurmctld
SlurmUser=slurm
controlMachine=vm-oracle-aarch64
controlAddr=vm-oracle-aarch64
NodeName=s01 CPUs=16 RealMemory=81631 State=UNKNOWN
 NodeName=s02 CPUs=8 RealMemory=16348 State=UNKNOWN
 NodeName=vm-oracle-aarch64 CPUs=4 RealMemory=24007 State=UNKNOWN

PartitionName=debug Nodes=s01,s02,vm-oracle-aarch64 Default=YES MaxTime=INFINITE State=UP

PlugStackConfig=/nix/store/k586va20bnkpwc9nyn896d4kjn260f4g-plugstack.conf/plugstack.conf
ProctrackType=proctrack/pgid
AuthType=auth/none
CryptoType=crypto/none
```

---------------
My configuration:  https://github.com/hakan-demirli/dotfiles/blob/8048e427ccee71392c80230d8d14e4b4774bb41b/hosts/common/services/slurm.nix

It does work if I setup the master to be my laptop and remove the aarch64 vps. All devices are on the same tailscale mesh network with same privilege permissions.
