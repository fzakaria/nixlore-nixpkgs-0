From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue2: occasional null pointer dereference
Date: Fri, 08 Aug 2025 12:36:41 +0000
Message-ID: <431553.c3167743379@nixpkgs.nixlore.dev>
In-Reply-To: <431553@nixpkgs.nixlore.dev>
References: <431553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431553#issuecomment-3167743379
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm relatively sure this is a bug due to a weird interaction with my LTE modem. The code files in the stack trace null mention ModemManager quite a few times, and it seems that the function that's failing is called when a modem disconnects. I don't have any numbers about this item. This is just kind of my gut instinct. According to when the core dumps were reported to be created, this can also happen at boot. 

Geoclue automatically restarts after the first failure and I haven't ever noticed it failing more than once at a time. I say about 10% of the time because it's about 10% of `nixos-rebuild switch`es that report that geoclue has crashed. 

I can't say I really use the functionality either. In fact, I can't really remember the last time geoclue has even remotely worked for me. There's just a bug in Cosmic DE that's easily bypassed by running geoclue.
