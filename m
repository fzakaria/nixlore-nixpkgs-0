From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Fri, 13 Mar 2026 07:19:39 +0000
Message-ID: <496820.c4053272654@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4053272654
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There is another problem with dynamic users, which is that [postgres peer authentication](https://www.postgresql.org/docs/current/auth-peer.html) requires a system user to postgres user name map.
> > [...]
> > Postgres does not support mapping an entire user group to a single user in peer authentication.
> 
> Postgres peer authentication can work with `DynamicUser = true` as long as you set `User = "openbao"`. At which point it is probably reasonable to set both `User = "openbao"` and `Group = "openbao"`. But please keep `DynamicUser = true` and remove your newly added `cfg.user` option. This change would also be properly backwards compatible and as such would not require a release not entry.

First of all, after my patch the default behaviour is still `DynamicUser = true`. The `user` option is `null` by default.

I don't think the `cfg.user` option should be removed. When I have `DynamicUser = true`, `caddy` could not access the socket at `/run/openbao/openbao.sock` even though the socket permission bits are set to 0660. This is fixed when I use a static user. As a reference, this is what it took for caddy to reverse proxy to openbao unix socket.
```nix
    systemd.services = {
      openbao = {
        serviceConfig = {
          User = username;
          Group = group;
          DynamicUser = lib.mkForce false;
          RuntimeDirectoryMode = lib.mkForce "0770";
          UMask = lib.mkForce "0007";
        };
      };
    };
```
