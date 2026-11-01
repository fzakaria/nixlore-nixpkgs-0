From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build x86_64-linux desktop with 32-bit pulseaudio anymore
Date: Sun, 01 Nov 2026 17:37:10 +0000
Message-ID: <581666.c6561478268@nixpkgs.nixlore.dev>
In-Reply-To: <581666@nixpkgs.nixlore.dev>
References: <581666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581666#issuecomment-6561478268
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which I guess leaves us with the LLVM memory usage issue. This seems to have been reported upstream as https://github.com/llvm/llvm-project/issues/230790, so we could theoretically do something equivalent to the [netbsd workaround for this](https://github.com/NetBSD/pkgsrc-wip/commit/b996097944a8cf8a06a4e74720efc627bbdbd63d) but this is obviously not my preference. It's probably still correct to do this in general if nixpkgs is still supposed to support i686 build machines, but I would still like the other thing if it's not a huge problem.

this has been worked around on staging-next in [`65c7ca8` (#580394)](https://github.com/NixOS/nixpkgs/pull/580394/commits/65c7ca86a440d125bfac446103ec475210aac6f7), [`ecee760` (#580394)](https://github.com/NixOS/nixpkgs/pull/580394/commits/ecee7602721112cfa6a04012798ac937dd036548), and [`232fc0e` (#580394)](https://github.com/NixOS/nixpkgs/pull/580394/commits/232fc0e035d7e2af17b755acc3ad2b02a193d9ed). not pretty, but ostensibly works. this was triggered by the fact that rustc has switched to building with llvm 23 this cycle, instead of 21, to fix some bugs that were starting to appear with the old version of llvm we default to globally.
