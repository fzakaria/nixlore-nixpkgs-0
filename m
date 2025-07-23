From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Wed, 23 Jul 2025 11:47:07 +0000
Message-ID: <426290.c3107443009@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#issuecomment-3107443009
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I'm a bit slow. Let me try to recap.

It seems it's already possible to use depmod configuration files by placing them into the `etc/depmod.d` directory of a package and they are actually read by current mechanisms. It's undocumented though.

This PR basically gives the user control over the depmod configuration by adding a few options, which also kind of document that functionality.

Is that correct so far?

After doing some research, using depmod seems to be the proper way to work with kernel modules and to handle overrides. As far as I understand, at the moment any kernel module package could just ship depmod files and do random configurations. That feels very hacky to me. I really like the approach to give users control of what should be done.

> This is extreme amounts of overengineering to specifically address one use case (unless there's something I'm missing), with badly maintained, vendor brained software. Do we really need this?

I don't think there is only the case with the VirtualBox module. It's just the most recent example. There is #213658 and #72698 also suggests that there are users for this. Overrides might be rarely needed, but they are needed at some places. It seems to me that this PR just reworks what's already possible and introduces the proper NixOS way for it, and it doesn't add that much more code.

So, please take another look on this PR, and let me know if I understood anything wrong. I can only see improvements here. I really would like to have this.
