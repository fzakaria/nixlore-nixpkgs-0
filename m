From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyperv-guest: add GPU-PV (dxgkrnl) support
Date: Fri, 03 Apr 2026 23:39:18 +0000
Message-ID: <502687.c4185630164@nixpkgs.nixlore.dev>
In-Reply-To: <502687@nixpkgs.nixlore.dev>
References: <502687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502687#issuecomment-4185630164
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Patryk27 have you fulfilled the host requirements? https://learn.microsoft.com/en-us/windows-server/virtualization/hyper-v/partition-assign-vm-gpu?source=recommendations&tabs=powershell#assign-gpu-partition-to-a-vm

The most basic checks I'd make are:
1. Fixed RAM to guest (dynamic is not supported, but I believe it would not let you start)
2. Added the partitioned GPU to the guest
3. Might need to enable resizable BAR and above 4G decoding in UEFI (probably not applicable considering WSL works)

But either way before checking if the kernel module is not working properly, does paravirtualized GPU work in the same VM if you install Windows guest matching your host?
