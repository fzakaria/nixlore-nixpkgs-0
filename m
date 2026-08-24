From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sdroxide: init at 1.5.0
Date: Mon, 24 Aug 2026 17:43:27 +0000
Message-ID: <555859.c5399072533@nixpkgs.nixlore.dev>
In-Reply-To: <555859@nixpkgs.nixlore.dev>
References: <555859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555859#issuecomment-5399072533
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heya, v1.5.0 just dropped btw.

:tada: 
Thanks for the heads-up, I'll update momentarily.

> I think the error message might be related to #544495

Thanks also for figuring this out before I had time to look!  =\^.\^=
... and for making this cool SDR toolset in the first place.

> You could also disable the VNNI path but I doubt this is the right way to go about this as most likely causing a performance hit. I don't suppose upgrading LLVM is an option?

Upgrading LLVM nixpkgs-wide is something which is being worked on in #524570, and it seems (to me!) much more likely to land than a rust-specific upgrade (as proposed in the PR you linked) since it was a lot of work for the `rustPlatform` maintainers to get it to use the default LLVM in the first place.

What I can do in the here-and-now is disable the VNNI path conditionally, based on LLVM version, and emit a warning on LLVM 22 and later, saying to remove the workaround.

PS: Is there an existing way to disable it at compile-time, or will I need to write a patch (and submit sdroxide a PR) ?

> There's gonna be more trouble down the road though: sdroxide vendors in rade_c, rtl_433 and faad2 which will need to be fetched. RADE downloads mid-build and these will probably have to be pre-fetched. RADE also needs cmake and the whole autoconf/automake shebang, and there's probably more stuff I forgot. Lastly, the gui libraries are dlopening vulkan-loader, libgl, libxkbcommon and wayland.

Yeah, I figured there was likely be a fair amount more work needed to get everything to build and work correctly... and even moreso if I wanted to de-vendor those dependencies.  I only stopped there because it was past 11pm in my timezone  \^\^

Side question, since you are in the thread anyhow: would you want to share maintainership of the nixpkgs drv?
