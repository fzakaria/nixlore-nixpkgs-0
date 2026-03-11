From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Wed, 11 Mar 2026 07:00:48 +0000
Message-ID: <496820.c4036953820@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4036953820
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think there are multiple other ways to get this working without a static user, can you upload the full file to a gist, so I have more context of what you're doing?

I investigated this a bit further and the problem of permissions on certificate keys could be mitigated by `SupplementaryGroups`. There is another problem with dynamic users, which is that [postgres peer authentication](https://www.postgresql.org/docs/current/auth-peer.html) requires a system user to postgres user name map.

```nix
services.openbao = {
  enable = true;
  settings = {
    storage.postgres = {
      connection_url = "postgresql://openbao@localhost";
    };
  };
}
```
Postgres does not support mapping an entire user group to a single user in peer authentication.

If you still need a gist file for this setup, I can produce one, but I think the point here is clear.

Edit: Another problem I had is that I could not have a service (e.g. Caddy) reverse-proxy to the socket listening on `/run/openbao/openbao.sock` despite setting `caddy` to be in the same group as the user running `openbao`, and the reason is
```
RuntimeDirectoryMode = "0700"
UMask = "0077"
```
so imo these should be 0750 and 0007.
