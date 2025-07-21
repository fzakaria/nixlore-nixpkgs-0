From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 17.6.3 -> 17.6.4
Date: Mon, 21 Jul 2025 22:45:30 +0000
Message-ID: <427242.c3099708503@nixpkgs.nixlore.dev>
In-Reply-To: <427242@nixpkgs.nixlore.dev>
References: <427242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427242#issuecomment-3099708503
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do the fixes not require updated kernel modules?

Actually, on a second look, I extracted the upstream vmmon.tar and vmnet.tar from both 17.6.3 and 17.6.4 bundles.

The tar files themselves differ across releases, however, their contents are the same:

```
# Extract bundles
user@amd64 ~ $ ./VMware-Workstation-Full-17.6.3-24583834.x86_64.bundle --extract vmware-17.6.3
Extracting VMware Installer...done.
user@amd64 ~ $ ./VMware-Workstation-Full-17.6.4-24832109.x86_64.bundle --extract vmware-17.6.4
Extracting VMware Installer...done.

# Kernel modules .tar sha256sum doesn't match
user@amd64 ~ $ sha256sum vmware-17.6.3/vmware-vmx/lib/modules/source/vmmon.tar                
256b0c31dbf1ed30f71e39464417aecc47715740d0f4ffab7d665aeb21be3c93  vmware-17.6.3/vmware-vmx/lib/modules/source/vmmon.tar
user@amd64 ~ $ sha256sum vmware-17.6.4/vmware-vmx/lib/modules/source/vmmon.tar                                
15a1dddc4e965cda78739f466f9db1314c4c13274701c3dd13e3588c3efec59d  vmware-17.6.4/vmware-vmx/lib/modules/source/vmmon.tar
user@amd64 ~ $ sha256sum vmware-17.6.3/vmware-vmx/lib/modules/source/vmnet.tar
cc56b8c03174638f1ccd29ef1e872b329d1263f02f9db57ef9ecdc8c2cb86ae7  vmware-17.6.3/vmware-vmx/lib/modules/source/vmnet.tar
user@amd64 ~ $ sha256sum vmware-17.6.4/vmware-vmx/lib/modules/source/vmnet.tar 
569f2435810d10278c4dfb6c7101086f5c7c029fee65877f649bc28de69d5c61  vmware-17.6.4/vmware-vmx/lib/modules/source/vmnet.tar

# Ok, do the files differ in content?
user@amd64 ~ $ mkdir vmmon-17.6.3 && tar -C vmmon-17.6.3 -xf vmware-17.6.3/vmware-vmx/lib/modules/source/vmmon.tar 
user@amd64 ~ $ mkdir vmmon-17.6.4 && tar -C vmmon-17.6.4 -xf vmware-17.6.4/vmware-vmx/lib/modules/source/vmmon.tar
user@amd64 ~ $ diff -urpN vmmon-17.6.3 vmmon-17.6.4                                                               
user@amd64 ~ $ echo $?                                                                                            
0
user@amd64 ~ $ mkdir vmnet-17.6.3 && tar -C vmnet-17.6.3 -xf vmware-17.6.3/vmware-vmx/lib/modules/source/vmnet.tar
user@amd64 ~ $ mkdir vmnet-17.6.4 && tar -C vmnet-17.6.4 -xf vmware-17.6.4/vmware-vmx/lib/modules/source/vmnet.tar
user@amd64 ~ $ diff -urpN vmnet-17.6.3 vmnet-17.6.4
user@amd64 ~ $ echo $?
0
```

So I think this is actually OK to release as is. Thank you, because I did not know to look for the kmod piece. I wasn't aware it was coming from a third-party
