From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 17:27:53 +0000
Message-ID: <498612.rc3065792387@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3065371457@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3065371457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3065792387
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -246,6 +246,12 @@
> 
> +- `nvidia-x11` proprietary kernel modules are now provided separately as `nvidia_x11.mod`, while `nvidia_x11.open` remains the open-source kernel module package. NixOS NVIDIA module wiring has been updated accordingly.

I completely agree with your vision that the current passthru design has historical baggage, and refactoring it into a subscope would indeed be a much more elegant solution.

However, I want to clarify that **I am not trying to change the semantics of `nvidia_x11` or `nvidia_x11.open` in this PR.** The boundary of this PR is strictly limited to refactoring the underlying build process: simply separating the proprietary kernel modules and reusing the packaging logic of the open-source modules. Removing the passthru or deprecating `hardware.nvidia.open` would introduce breaking changes and is definitely out of scope for this specific PR.

I think it would be best to track that architectural improvement in a separate Issue or follow-up PR. Let's keep this PR focused on the internal decoupling of the kernel modules first.
