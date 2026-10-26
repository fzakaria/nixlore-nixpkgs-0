From: "ColorfulRhino" <ColorfulRhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot
Date: Mon, 26 Oct 2026 16:06:48 +0000
Message-ID: <578910.c6420842682@nixpkgs.nixlore.dev>
In-Reply-To: <578910@nixpkgs.nixlore.dev>
References: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910#issuecomment-6420842682
X-GitHub-Login: ColorfulRhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the `autofs4` module got a signature in kernel 7.3, but this signature is not accepted by the default kernel for some reason:

**Kernel 7.2.10:**

```
modinfo /nix/var/nix/profiles/system-400-link/kernel-modules/lib/modules/7.2.10/kernel/fs/autofs/autofs4.ko.xz
filename:       /nix/var/nix/profiles/system-400-link/kernel-modules/lib/modules/7.2.10/kernel/fs/autofs/autofs4.ko.xz
license:        GPL
description:    Kernel automounter support
alias:          autofs
alias:          fs-autofs
alias:          devname:autofs
alias:          char-major-10-235
depends:        
intree:         Y
name:           autofs4
retpoline:      Y
vermagic:       7.2.10 SMP preempt mod_unload
```

**Kernel 7.3:**

```
modinfo /nix/var/nix/profiles/system-401-link/kernel-modules/lib/modules/7.3.0/kernel/fs/autofs/autofs4.ko.xz
filename:       /nix/var/nix/profiles/system-401-link/kernel-modules/lib/modules/7.3.0/kernel/fs/autofs/autofs4.ko.xz
license:        GPL
description:    Kernel automounter support
alias:          autofs
alias:          fs-autofs
alias:          devname:autofs
alias:          char-major-10-235
depends:        
intree:         Y
name:           autofs4
retpoline:      Y
vermagic:       7.3.0 SMP preempt mod_unload 
sig_id:         PKCS#7
signer:         
sig_key:        
sig_hashalgo:   unknown
signature:      
```

Maybe my `modinfo` just can't read the signature due to missing support (?)

```
modinfo --version
kmod version 31
+ZSTD +XZ -ZLIB -LIBCRYPTO -EXPERIMENTAL
```

@z10bn @EpicEric I think reopening this is valid since *something* broke.
Maybe we can change the title from something generic to e.g. the error message like "Failed to insert module 'autofs4': Key was rejected by service"?
