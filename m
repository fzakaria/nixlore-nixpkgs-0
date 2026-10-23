From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Fri, 23 Oct 2026 14:07:35 +0000
Message-ID: <576266.c6366800552@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6366800552
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exactly my thinking. That means we could already start a merge request to version-bump tuxedo-drivers for nixpkgs, right? But this still needs this postpatch makefile stuff or should we wait for something settling there on kernel depmod changes settling here?

Yes, I think the `tuxedo-drivers` update can proceed regardless. I am not comfortable making that PR myself since I am quite new to NixOS, but from what I can tell, these changes are needed besides the version and the hash:

- Remove ` $(MAKEFLAGS)` from the kernel make calls in the top-level `Makefile`, for example with `substituteInPlace Makefile --replace-fail ' $(MAKEFLAGS)' ""` in `postPatch`. That is about the `cmd_sign` flag from #571181, not about depmod.
- Change the udev path in `postInstall` from `usr/lib/udev` to `files/usr/lib/udev`, since upstream moved it in 4.21.0.

Depmod does not need any adjustments anymore: on master, `kernelModuleMakeFlags` (which the package uses) already contains `DEPMOD=true` (since b46ebdd). And the existing `no-cp-usr.patch` still applies to 4.25.0.
