From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2-minimal: fix aarch64-linux build
Date: Mon, 25 May 2026 23:59:37 +0000
Message-ID: <523245.c4538214316@nixpkgs.nixlore.dev>
In-Reply-To: <523245@nixpkgs.nixlore.dev>
References: <523245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523245#issuecomment-4538214316
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wording of this seems to imply that SBCL on aarch64-linux is capable of enabling floating-point traps but just leaves `:TRAPS NIL` in `(sb-int:get-floating-point-modes)`, for some reason. Is that the case? Or is SBCL actually incapable of enabling floating-point traps on aarch64-linux? If the latter then the patch is necessary to preserve soundness I suppose. If the former, the patch is still prudent but a bug should also be opened against SBCL, I would think.

Yes great question! I don't know. All I currently know is that, at least in Hydra and in the specific `aarch64-linux` VM I've been using (which runs emulated on my `x86_64-linux` machine via QEMU), the `sbcl` from Nixpkgs does not enable floating-point traps. So yeah it definitely could be an upstream SBCL issue, or perhaps an issue with the way SBCL is built on `aarch64-linux` in Nixpkgs specifically? (Or is it possible that this can vary between different `aarch64-linux` CPUs, similar to how SIMD features can be either present or absent? I wouldn't think this is the case, but I'm a bit out of my depth here.)

> I guess it depends on one's definition of nontrivial. In the past Matt has been quite open to suggested changes if they're submitted to him with a thorough explanation of one's motivation and justification for the change. Note that the code for these checks appears to have changed a bit since ACL2 8.6.

Yep that makes sense! I probably won't take the initiative to try to upstream this but if you'd like to then that seems great to me.
