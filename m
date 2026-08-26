From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Wed, 26 Aug 2026 10:09:59 +0000
Message-ID: <552774.c5423797113@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5423797113
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that with this we can also get rid of an [old custom 9pfs patch in qemu](https://github.com/NixOS/nixpkgs/blob/5f75813554c92857d36270da8e132bd8abef4ca0/pkgs/by-name/qe/qemu/force-uid0-on-9p.patch) and [stop applying it](https://github.com/NixOS/nixpkgs/blob/21afb5bff18125a272b395974ce0a2a0aa563321/pkgs/by-name/qe/qemu/package.nix#L288) [1]

Ah very interesting that's why we don't have to do this UID mapping for 9p because we just patched it into QEMU.

> I would open a PR to fix it, but I think merging this and getting rid of it completely is the better option.

Not sure that this is the right thing to do. If we remove this patch we bascially cannot use 9p to share the Nix Store from a sandbox anymore. But let's not have this discussion here. Feel free to open an issue for it.
