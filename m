From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 29 Oct 2025 11:00:14 +0000
Message-ID: <450864.c3460931831@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3460931831
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder about flipping the logic to be more in line with the rfc39 approach? GitHub becomes the source-of-truth, and periodic team syncs (invites/removals) are done by the rfc39 bot.
>
> I'm sure we discussed this before, but OTTOMH I can't remember why we decided against this approach.

This was one of the options considered in https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3360247271 (and following), but I argued against it in https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3366610483. My main arguments were security and consistency with a potential move *away* from rfc39 for different reasons.

Now, I guess we can address the problems mentioned in that comment that currently exist with the rfc39 implementation in a different way, too. The security aspect still makes me very uneasy about a nixpkgs -> github migration, though. It's rather simple to add members to precisely one team (nixpkgs-maintainers) as rfc39 currently does. But to migrate team membership, we need to be very careful on *which* teams we can migrate memberships to, so that we don't accidentally allow privilege escalating, for example by merging members into the nix team or security team or core team (especially the latter has a lot of privileges!), ...

AFAIK we can't provide "scoped" privileges for the org-wide team maintenance token, that would be used for that. Although I'm not sure whether GitHub Enterprise could solve that?
