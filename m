From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaction: 2.3.0 -> 2.3.1; reaction-plugin-nftables: init
Date: Tue, 05 May 2026 22:33:39 +0000
Message-ID: <516622.c4383654331@nixpkgs.nixlore.dev>
In-Reply-To: <516622@nixpkgs.nixlore.dev>
References: <516622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516622#issuecomment-4383654331
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mweinelt, thanks for your PR and message!

Indeed, it's very weird. There was an issue with how CIDR masks were not encoded in the way nftables wanted to receive them, I didn't test that.
Now the plugin properly shutdowns when one of it's actions quit, so you're not spammed and reaction exits as well.
But an error in an action doesn't make the action quit.

Can you try again using the last commit from the main branch?

The nftables plugin is still in beta, so your help is greatly appreciated!

And beware, you're missing `ipv4only/ipv6only = true` and `version = "ipv4"/ipv6"` in your `unban4`/`unban6` actions.
You can also use the nftables action with `version = "ip"` that creates one set for ipv4 and one for ipv6, so you only need one ban and one unban action for both ip versions :)
