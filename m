From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Fri, 08 May 2026 16:34:40 +0000
Message-ID: <517991.c4408065952@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4408065952
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I appreciate the feedback. The bigger goal here was that 

* I wanted unattended boot to my machine while keeping important bits encrypted—which is a think the TPM is a decent choice for
* A backup key for if/when I need to do maintenance on the drive
* Can be used early in the boot process since ZFS is root

zpfms seemed simpler & met the criteria—albeit I had to write module glue code. It’s a bit unfortunate that I’m booting off of this setup & am reliant on it, but I didn’t see another good option.

I based the code off of some of the existing modules purely by pattern since I’m not used to poking this low in the system. …I also didn’t like that I needed to touch the ZFS code either, but it seemed—at least naïvely—to me that it was the ‘best’ way given Clevis was doing similar (but with extra moving parts).

> `ImportCredential`

I have no idea how this operates or how you would stack this.

If there is an alternative way to keeping tzpfms, I’m all ears tho. The _experience_ has been seamless & good once I wrote the code/tests.
