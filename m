From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Thu, 23 Oct 2025 06:01:42 +0000
Message-ID: <443122.c3435292769@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3435292769
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure putting the kernel version in the version string is such a justification

It's _not_, _not by itself_.

However when I look at the current state of kernel modules on Nixpkgs, I see they are ignored by updater bots (like r-ryantm), just because they have `kernel.version` in their `version` or `name` attribute.

This would definitely improve that situation. Sure we can also make it a packageset override like @K900 mentioned). But potentially kernel team can set more reasonable defaults just by updating one file later. I also see builder functions as more composable and stronger than a hook (especially as we are doing this via `lib.extendMkDerivation`, just like @philiptaron mentioned).

I would also like to mention that kernel modules are generally written in C and follow the same structure, so we likely won't encounter any packaging difficulties in now and the foreseeable future. Kernel community move a lot slower.

So in the interest of getting our kernel module maintenance status sorted out, can we stop bikeshedding this one? I also welcome any bid to refactor this into a hook, I am not doing so because I am not much familiar with hooks and builder functions are more approachable :P
