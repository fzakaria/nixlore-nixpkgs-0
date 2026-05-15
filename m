From: "Random-Scientist" <Random-Scientist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC: No hardware key (yubikey) option on darwin
Date: Fri, 15 May 2026 01:09:33 +0000
Message-ID: <520227.c4455996771@nixpkgs.nixlore.dev>
In-Reply-To: <520227@nixpkgs.nixlore.dev>
References: <520227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520227#issuecomment-4455996771
X-GitHub-Login: Random-Scientist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after further investigation it seems the issue is that PCSC uses uint32_t for `RETVAL` (according to [a KeePass comment](https://github.com/keepassxreboot/keepassxc/blob/7c7ca4575e7fe6c3412d3fffcd1d5ad580211a17/src/keys/drivers/YubiKeyInterfacePCSC.cpp#L34-L37)) on Darwin but a #defined constant `SCARD_E_FILE_NOT_FOUND` is still a `LONG` literal, and it's getting directly returned from a closure that is meant to return `RETVAL`.
I'm not yet sure if:
* the nixpkgs packaging of `pcsclite` is misconfigured on darwin
* our cmake patches don't  or break configuration of `pcsclite` on darwin
* this is a keepass bug and a fix should be submitted to upstream (unlikely, since the project builds fine in their environment.)
