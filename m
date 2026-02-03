From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.miopen: strip dependency on prebuilt kernels for hardware that's not requested
Date: Tue, 03 Feb 2026 12:55:27 +0000
Message-ID: <484006.c3841149408@nixpkgs.nixlore.dev>
In-Reply-To: <484006@nixpkgs.nixlore.dev>
References: <484006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484006#issuecomment-3841149408
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  * amdgpu module probably isn't the right place by convention

The `amdgpu` module already puts  `rocmPackages.clr`, `pkgs.rocmPackages.clr.icd` into `hardware.graphics.extraPackages`. perhaps instead of an overlay, we could have it insert the arch-specific pkgs subset (e.g. `rocmPackages.gfx1102.clr[.icd]`)?

>     * Currently, rebuilding for a specific ISA involves rebuilding so many layers of host + ISA code that it's not a good UX and most people don't have the build resources to do it anyway

Yeah, it's pretty rough. I'd like to find ways that we can build some ISA-family bundles and get them cached.

>     * There are upcoming big changes to how offload code is shipped/built to split it per ISA when [kpacks land that mean we'll probably want to radically change things up](https://github.com/ROCm/TheRock/blob/main/docs/rfcs/RFC0008-Multi-Arch-Packaging.md) so that offload builds are per ISA and separate and that host builds can be cached independently. This would be able to have good UX, and have cache hits for the ISA derivations, but likely requires rethinking things fairly significantly.

Is there no way to do this with the current derivations? i.e. lazy link in the KDB files with a wrapper derivation? that could get us some wins in the short term.

> If we do change anything now it seems nicer to mirror the CUDA interface there; I'm pretty uncertain whether we should hold off with kpacks coming soon, since if we introduce a nice interface for this but it isn't compatible with how kpacks will work that'll be more churn for everyone.

From what I can read of the kpack issue, it doesn't look like it will drop particularly soon, it's still pretty experimental. I'd like to help work on the ergonomics of what we currently have and get a decent short-term solution in place.

> Probably a good time for a tracking / planning issue for the upcoming kpack changes.

Happy to take this conversation to a tracking / planning issue when created.
