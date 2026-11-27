From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: order after nss-user-lookup.target
Date: Fri, 27 Nov 2026 10:41:33 +0000
Message-ID: <590318.rc4718364909@nixpkgs.nixlore.dev>
In-Reply-To: <590318.patch.d43628db55ad@nixpkgs.nixlore.dev>
References: <590318@nixpkgs.nixlore.dev> <590318.patch.d43628db55ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590318#discussion_r4718364909
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -296,6 +296,9 @@ in
>      systemd.sockets.nix-daemon.wantedBy = [ "sockets.target" ];
>  
>      systemd.services.nix-daemon = {
> +      after = [ "nss-user-lookup.target" ];
> +      wants = [ "nss-user-lookup.target" ];

```suggestion
```

> Or in other words: if you hack on some networked user database project, then make sure you order your
service `Before=nss-user-lookup.target` and that you pull it in with `Wants=nss-user-lookup.target`.
However, if you hack on some project that needs the user database to be up in full, then **order your service
`After=nss-user-lookup.target`, but do *not* pull it in via a `Wants=` dependency.**

from https://github.com/systemd/systemd/blob/1802ecac737db650de07d2f8a70a186349aac49a/docs/UIDS-GIDS.md?plain=1#L329
