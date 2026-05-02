From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 02 May 2026 22:52:45 +0000
Message-ID: <498612.c4364893220@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4364893220
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi, if I’m understanding this correctly: before this PR was merged, `lib32` was set to `libsOnly` and `kernel` was `null`, so no kernel modules should have been produced in the first place. Also, legacy 340 is marked as `broken` on kernels `>= 6.7`, so `linuxPackages.nvidia_x11_legacy340` itself is unusable.

So what you’re saying is: even in this kind of “already-unreasonable / unsupported” access pattern, you’d prefer it to fail in a more explicit way—e.g. by throwing an explicit error as you suggested, or by not defining the attribute at all—so that the resulting debugging signal is easier to understand, right?

I think the simplest approach would be to add an assertion in `kernel-modules.nix`.
