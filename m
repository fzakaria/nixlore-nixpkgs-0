From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Sat, 14 Mar 2026 18:14:32 +0000
Message-ID: <488676.c4061018333@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-4061018333
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally insisted on splitting this change set and the one that introduces RFC42-style options (#410912) into two PRs because the combined changes were getting too large. Critically, I suggested doing the version update *first* and then subsequently change the option format. Considering the complexity that has since appeared in this change set due to the upstream configuration changes that can just be avoided (read: pushed onto the user lol) when doing RFC42 first, maybe it would have been smarter to suggest the other way around, but I evidently didn’t have the necessary foresight to do so. Neither did I anticipate that it would take this long and multiple people to have to take up this work, I assumed it would let the version upgrade pass faster without the bikeshedding on the RFC42 options.

So, sorry about that. Maybe it still would be smarter to do it the other way around to avoid any further work on the NixOS module to integrate the new configuration format that would just be thrown away soon after in favor of RFC42. If you want me to, I can untangle the RFC42 changes so they apply on top of master, either for @Jappie3 to use in his PR, or I can open another if he’s (understandably) burnt out on this.

> These files held secrets and now they've been inlined into the main configuration, so I wonder if we need to come up with some form of secret management capability.

IIRC, the RFC42 options support setting include directives. That’s the cleaner solution imo.
