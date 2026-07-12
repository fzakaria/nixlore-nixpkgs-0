From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan loader should filter out non-nixpkgs libraries
Date: Sun, 12 Jul 2026 18:28:00 +0000
Message-ID: <540302.c4952280394@nixpkgs.nixlore.dev>
In-Reply-To: <540302@nixpkgs.nixlore.dev>
References: <540302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540302#issuecomment-4952280394
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure this isn't just an nvidia driver bug?

Of course not. It's a closed-source driver with no debug info, so I can't possibly interpret the backtrace. I guess we could ask @mikaeladev to open an issue with Nvidia, but there's a very good chance they will simply declare the way the driver is used as unsupported. Still, might be worth a shot.

> I'd like to see an upstream-friendly design so we don't have to carry a patch forever

So would I, but I couldn't come up with something that would be compelling for upstream. Some sort of generic filtering mechanism? Why would they take it? Putting myself in their shoes, this looks like a problem that is totally specific to nixpkgs programs.

I totally understand the reluctance to maintaining a patch. I just don't see another option.

> and a clear explanation of why e.g. setting `VK_DRIVER_FILES` in the environment is insufficient.

The problem with all approaches that rely on environment variables, and what made nixGL unusable for me, is as follows:

1. Have a nixGL-wrapped program, e.g. kitty
1. kitty starts a nixpkgs program: inherits kitty's environment, all good
1. kitty start a program from the host: inherits kitty's environment, you get library conflict because you're mixing host and nixpkgs libraries

If you want to solve this properly by just using environment variables, you would need to

1. wrap nixpkgs programs to set things up for nixpkgs; this is workable, it's what nixGL module in HM does
1. wrap _programs from the host_ to reset the environment to host OS settings; this is IMHO not workable.

I can imagine it being workable for a terminal like kitty: just prefix commands that run host programs with a generic wrapper. But what about the case where you have Firefox from nixpkgs, and you want to open a downloaded file with the PDF reader from the host OS? Are you seriously going to modify host's `.desktop` files to use a wrapper?
