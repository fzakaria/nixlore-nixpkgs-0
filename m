From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: only link initrd when enabled
Date: Tue, 19 May 2026 00:31:53 +0000
Message-ID: <517546.c4483424278@nixpkgs.nixlore.dev>
In-Reply-To: <517546@nixpkgs.nixlore.dev>
References: <517546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517546#issuecomment-4483424278
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! :wave:

What's the rationale behind this change? The commit message and the PR body only describe what the change does, but not why this is desirable.

This is AFAICT changing a poorly defined interface from the NixOS `config.system.build` that's been like it is for over half a decade.

Without knowing *why* this change was needed, I can't determine if I'm even really doing something wrong, or if this is a change for the sake of it.

The `boot.initrd.enable` option previously meant "without the NixOS initrd semantics", and the `system.build.initialRamdisk`/`system.boot.loader.initrdFile` pair would still provide the `initrd` to the generation.

With this change, any external stage-1 ends-up not being copied, and maybe even built if it relied on these  semantics. Furthermore, generation building gets into a weird state, where *at least for GRUB*, no generation gets added to the boot menu. Though in my specific case it would be awkward as it wouldn't boot anyway. As would most, if not all, NixOS systems without a stage-1.

What's the correct way, now, to drop a stage-1 image so that it is *correctly* used by the NixOS system, without enabling either of the NixOS stage-1?
