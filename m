From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/slurm: different PlugStackConfig on different architectures
Date: Wed, 01 Oct 2025 12:02:49 +0000
Message-ID: <447698.c3355995302@nixpkgs.nixlore.dev>
In-Reply-To: <447698@nixpkgs.nixlore.dev>
References: <447698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447698#issuecomment-3355995302
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you.

The issue was happening due to stale slurm state. I am so used to impermanence that I did not even consider slurm persisting state.
* I ball-parked 80GB RAM, which was more than physical. But then reverted it to 32GB.
```python 

❯  scontrol show node s01
   RealMemory=32000 AllocMem=0 FreeMem=77502 Sockets=16 Boards=1
   CfgTRES=cpu=16,mem=32000M,billing=16
   Reason=Low RealMemory (reported:79720 < 100.00% of configured:81631) [slurm@2025-10-01T14:20:56]
```
* This got stuck and nodes dropped to invalid.
```python
❯ sinfo -R
REASON               USER      TIMESTAMP           NODELIST
Low RealMemory (repo slurm     2025-10-01T14:20:56 s01
Low RealMemory (repo slurm     2025-10-01T14:17:40 vm-oracle-aarch64


❯ slurmd -C
NodeName=s01 CPUs=16 Boards=1 SocketsPerBoard=1 CoresPerSocket=8 ThreadsPerCore=2 RealMemory=79720
UpTime=0-00:25:28
```
I rebooted hoping impermanence would delete all transient files but that did not solve it.
I had to manually reconfigure slurm:
```python

❯ sudo scontrol reconfigure
```
This is why it was working with my laptop but not with aarch64 vps.

Now, all is good:
```python
❯ sinfo
PARTITION AVAIL  TIMELIMIT  NODES  STATE NODELIST
debug*       up   infinite      1  drain vm-oracle-aarch64
debug*       up   infinite      1   idle s01
```
**TLDR:** Persistent corrupted state.
