From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-init: fails to setup `/etc` on an empty root, resulting in a failure to `systemctl switch-root`
Date: Fri, 10 Oct 2025 21:13:36 +0000
Message-ID: <450765.c3392324248@nixpkgs.nixlore.dev>
In-Reply-To: <450765@nixpkgs.nixlore.dev>
References: <450765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450765#issuecomment-3392324248
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This probably has nothing to do with / on tmpfs but you just didn't recognize it before because your /etc was already populated by previous generations.

No this isn't the case. With the previous activation logic, if I view `/sysroot` before `initrd-nixos-activation.service`, I see that `/etc` is empty (except for a few files/folders that I bind mount). Past that service, `/etc` ends up populated with `/etc/static` and all of the relevant symlinks in place. It was this observation that led me to the conclusion.

> nixos-init can only be used with system.overlay.enable = true and services.userborn.enable = true. I should've added these as assertions to the nixos-init module.

I agree, these would be nice, as I hadn't even known these modules existed otherwise. I'll test my system again with these modules activated as well.
