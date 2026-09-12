From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: restore 9p support for darwin; add darwin.linux-builder back to release blocker
Date: Sat, 12 Sep 2026 08:44:18 +0000
Message-ID: <562444.c5644815901@nixpkgs.nixlore.dev>
In-Reply-To: <562444@nixpkgs.nixlore.dev>
References: <562444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562444#issuecomment-5644815901
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this doesn't belong in the qemu-vm module but in the Linux builder module. The only thing you seem to need is a shared directory for the keys. You can just add these via qemu.options there. I can look into it and prepare a patch but I cannot test it (which is one of the core issues here).

This would also mean that it's easier to evolve the qemu-vm module without affecting the Linux builder in the future.
