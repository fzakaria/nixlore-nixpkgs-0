From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 4.0.2 -> 4.0.4
Date: Mon, 01 Jun 2026 03:26:19 +0000
Message-ID: <467914.c4589290455@nixpkgs.nixlore.dev>
In-Reply-To: <467914@nixpkgs.nixlore.dev>
References: <467914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467914#issuecomment-4589290455
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Regression in [ncroxon/gnu-efi#77](https://github.com/ncroxon/gnu-efi/pull/77).
> 
> This was fixed in the latest release.

Not true, syslinux is linking to efilib's efisetjmp but not thru the header so syslinux incorrectly depends on the symbol name of setjmp. That's the error you've encountered. Upstreamed refused to revert that change and I couldn't figure out how to fix this otherwise. Now that other distributions have updated to 4.0.4 they probably have relevant patches for syslinux.
