From: "headblockhead" <headblockhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vanilla-wiiu: init at 0-unstable-2026-09-22
Date: Sun, 02 Aug 2026 22:42:18 +0000
Message-ID: <479026.c5160694618@nixpkgs.nixlore.dev>
In-Reply-To: <479026@nixpkgs.nixlore.dev>
References: <479026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479026#issuecomment-5160694618
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! 

Luckily a module isn't required for vanilla to function.

To explain in short, vanilla is currently split into `vanilla` and `vanilla-pipe`, which are both built by this package.
- `vanilla-pipe` handles operating the WiFi device using a builtin modified version of `wpa-supplicant`, and creates a socket for `vanilla` to connect to.
- `vanilla` handles rendering the GUI, and operating `vanilla-pipe`.

The reason I haven't created a module for `vanilla-pipe` in this PR is because `vanilla` (the GUI) by itself can gather elevated privilege* and launch an instance of `vanilla-pipe` as needed during runtime, which it does by default.

The reason a module would be useful to add is for running `vanilla-pipe` on a server somewhere to forward the data over to the `vanilla` GUI, but this isn't required to run and use the main GUI, because by default the GUI will launch `vanilla-pipe` itself.

*Also, re-reading the thread, @ihaveamac raises a good point about the Polkit rules, I'll take a look at that.
