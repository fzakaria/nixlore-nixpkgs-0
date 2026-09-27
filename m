From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/beszel.agent: fix GPU monitoring, expose SKIP_GPU and GPU_COLLECTOR
Date: Sun, 27 Sep 2026 15:44:57 +0000
Message-ID: <508090.c5857349723@nixpkgs.nixlore.dev>
In-Reply-To: <508090@nixpkgs.nixlore.dev>
References: <508090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508090#issuecomment-5857349723
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified the zfs part on two hosts running this branch, both with zfs, `smartmon.deviceAllow` set (so `/dev` is an allow-list) and `PrivateUsers=false`:

- raidz2 pool + NVIDIA (`nvidia-smi`) + SMART on three disks, all through one `DeviceAllow` list (`/dev/zfs rw`, `char-nvidia* rw`, the disks)
- raidz pool + `amd_sysfs` + SMART

Pool capacity/health, GPU and SMART data all show up in the hub, nothing zfs- or permission-related in the journal.
