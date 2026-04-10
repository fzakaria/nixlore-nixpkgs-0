From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 15:59:38 +0000
Message-ID: <498612.rc3065371457@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.2a8264c7af54@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.2a8264c7af54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3065371457
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -246,6 +246,12 @@
> 
> +- `nvidia-x11` proprietary kernel modules are now provided separately as `nvidia_x11.mod`, while `nvidia_x11.open` remains the open-source kernel module package. NixOS NVIDIA module wiring has been updated accordingly.

If we're changing semantics `nvidia_x11{,.open}` now, I believe we should get rid of the passthru. Passthru `.open` has always been a mistake, a bad ux, and a source of confusion.

As to picking the alternative... well a subscope is an obvious one, albeit might feel like an overkill
