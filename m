From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: Avoid adding to extra-sandbox-paths with fixBinary
Date: Sat, 28 Feb 2026 14:13:55 +0000
Message-ID: <494593.c3977222328@nixpkgs.nixlore.dev>
In-Reply-To: <494593@nixpkgs.nixlore.dev>
References: <494593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494593#issuecomment-3977222328
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if the interpreters are not accessed through those paths, the impurity is introduced, just through the kernel. Adding the paths is a (maybe weird?) way of documenting that fact.

It should be possible, with some work in Nix, to make use of the fact that "binfmt_misc namespaces" exist (actually just that each user namespace has its own binfmt_misc): https://github.com/torvalds/linux/commit/21ca59b365c091d583f36ac753eaa8baf947be6f. This way, we can avoid having binfmt_misc emulators contaminate native and cross builds altogether. I intend to work towards that.

I originally didn't mention this because I haven't got that working yet, and because I thought avoiding impurity as much as possible was obvious.
