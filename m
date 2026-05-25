From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: patched Discord Canary NVENC screenshare regresses after NVIDIA kernel-modules refactor
Date: Mon, 25 May 2026 19:02:58 +0000
Message-ID: <523958.c4536559023@nixpkgs.nixlore.dev>
In-Reply-To: <523958@nixpkgs.nixlore.dev>
References: <523958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523958#issuecomment-4536559023
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without knowing what component discord is trying to use it will be difficult to figure out the reason, especially since this seems to involve 3 parts (vulkan (thus presumably egl), nvenc and cuda).

Could you perhaps try to run discord with `LD_DEBUG=libs LD_DEBUG_OUTPUT=$(pwd)/nvidia` to capture the dynamic loading of libraries; and then `grep -E "cuda|encoder"` over the resulting files to see if the associated libraries are actually being loaded.

@ccicnce113424 since you did the refactor could you perhaps figure out what differs between the implementations in  this case
