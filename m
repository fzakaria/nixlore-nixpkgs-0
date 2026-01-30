From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stevenblack: add `whitelistRegex` option
Date: Fri, 30 Jan 2026 22:49:51 +0000
Message-ID: <484658.c3826187495@nixpkgs.nixlore.dev>
In-Reply-To: <484658@nixpkgs.nixlore.dev>
References: <484658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484658#issuecomment-3826187495
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little more hesitant to accept this change in comparison to the earlier one, which added `whitelist`. Even with that previous PR I noted that these sorts of options were more useful as a higher-order module that affected the final `/etc/hosts` file creation. Then, I was hesitant but fine with the idea of adding a whitelist module, but I'm even more hesitant to accept this one because I feel like its setting a bad precedent for what this module should be doing.

Overall, it seems like the only module options this module has so far are fancy wrappers for `pkgs.runCommand` with `sed`, not that there's anything wrong with it, but it's still something I think is more suitable at a higher level, not down here. I'd rather avoid having module options that simply tinker with the stevenblack host entries.

I'm open to changing my mind, but I hope you understand where I'm coming from.
