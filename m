From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/network-interfaces-scripted: address unit ordering blocks NFS unmounting on shutdown
Date: Mon, 14 Sep 2026 00:19:13 +0000
Message-ID: <559162.c5657331148@nixpkgs.nixlore.dev>
In-Reply-To: <559162@nixpkgs.nixlore.dev>
References: <559162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559162#issuecomment-5657331148
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not replying sooner but I was pretty busy and this is took some effort.

I think your solution of adding a dependency directly remote-fs.target may be ok to do by default, but it doesn't solve the underlying issue: there could be a similar failure with something else that needs network on shutdown (like a backup job). The problem is that since the `network-addresses-*.service` are detached from the boot process, when systemd reverses the dependency graph for shutdown, they are stopped very early. 

After a lot of thinking I may have a clean solution: just adding
`Before=network-online.target`  to `network-addresses-*.service`. This shouldn't have any effect on boot, but it delays the teardown of the network *after* `network-online.target` on shutdown, so everything that critically requires network to work will be able to stop cleanly.

I tested that this fixes your test (thanks for writing one!) and all other networking tests are still good.
