From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_22,nodejs_24,nodejs_26: apply October security updates
Date: Mon, 26 Oct 2026 14:22:45 +0000
Message-ID: <579225.c6418409039@nixpkgs.nixlore.dev>
In-Reply-To: <579225@nixpkgs.nixlore.dev>
References: <579225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579225#issuecomment-6418409039
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this doesn't make sense. no active staging-next cycle is happening, so it makes no sense to send a change to staging-next; it won't reach master any faster. every change right now has to either go to master or staging. nodejs 26 and 22 have *already* been patched on master, and the nodejs 24 upgrade is on staging. overriding c-ares in nodejs 24 is also a mass-rebuild, and we can't take that on current master; the global upgrade is already on staging. the only thing that *might* make sense here is *conditionally* overriding c-ares on nodejs 22 and 26.

our nodejs maintainers *might* want to take a fix to do the c-ares override on non-nodejs 24 on current master. but for now, i'm closing this. open a new pr/reopen if you've cleaned it up, including retargeting to the right branch.
