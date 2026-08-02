From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: regenerate authorized_principals on startup
Date: Sun, 02 Aug 2026 20:44:45 +0000
Message-ID: <547487.r4839672958@nixpkgs.nixlore.dev>
In-Reply-To: <547487@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487#pullrequestreview-4839672958
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Personally, I am not a fan of the `authorized_principals` bits. That feature needs additional configuration and has next to no documentation. Adding code to `nixos/forgejo`, even just these few lines, would in my opinion suggest to users that `nixos/forgejo` does fully support this feature, when in reality it doesn't.

I feel like this is better suited as an additional example in https://wiki.nixos.org/wiki/Forgejo. If we find that more than just a handful of users use it, I am open to revisit this.

As for the technical aspects of this: This regresses the executable path in `authorized_keys` if `services.forgejo.useWizard` is set to `true`. I don't know how many users out there use `cfg.useWizard`, but we can't just break their setup for the sake of getting rid of `forgejo admin regenerate keys` in `systemd.services.forgejo.preStart`, even if that would be nice.

PS: I'll leave this as blocking review for now, but please don't consider this decision to be final. The Forgejo team, as it currently stands, exists of 7 members. I am just one of them.
