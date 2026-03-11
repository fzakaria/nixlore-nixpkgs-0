From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Wed, 11 Mar 2026 12:10:02 +0000
Message-ID: <496820.c4038786461@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4038786461
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is another problem with dynamic users, which is that [postgres peer authentication](https://www.postgresql.org/docs/current/auth-peer.html) requires a system user to postgres user name map.
> [...]
> Postgres does not support mapping an entire user group to a single user in peer authentication.

Postgres peer authentication can work with `DynamicUser = true` as long as you set `User = "openbao"`.
At which point it is probably reasonable to set both `User = "openbao"` and `Group = "openbao"`. But please keep `DynamicUser = true` and remove your newly added `cfg.user` option.  This change would also be properly backwards compatible and as such would not require a release not entry.
