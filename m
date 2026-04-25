From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyperv-guest: add GPU-PV (dxgkrnl) support
Date: Sat, 25 Apr 2026 16:23:21 +0000
Message-ID: <502687.c4320049353@nixpkgs.nixlore.dev>
In-Reply-To: <502687@nixpkgs.nixlore.dev>
References: <502687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502687#issuecomment-4320049353
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With those two:
```
Set-VM -LowMemoryMappedIoSpace 1Gb -VMName $vm
Set-VM -HighMemoryMappedIoSpace 32GB -VMName $vm
```
... I don't get the `dxgglobal_getiospace: Unable to allocate mmio memory: -6` and `dxgglobal_init_global_channel: getiospace failed: -6` errors anymore, but `cuInit` still returns 100 - I'm not sure what going on, so I can't really test the changes here 😢 

Probably something's weird on my side, just can't put my finger on it.
