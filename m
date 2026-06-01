From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Mon, 01 Jun 2026 10:07:45 +0000
Message-ID: <526488.c4591583646@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4591583646
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like problem is
>  BindReadOnlyPaths = [ 
>    builtins.storeDir 
>    "/etc/" 
>  ] 
>  ++ cfg.extraConfigFiles 
> when extraConfigFiles point inside of /etc/wpa_supplicant this breaks that chown -R

There's a more specific `BindPaths=/etc/wpa_supplicant`, though, which I think
should make the entire directory writable.

I'm also not sure how `chown` could fail with:
```
/etc/wpa_supplicant/home.conf Read-only file system
```
while at the same time `touch /etc/wpa_supplicant/imperative.conf` works.

I'll have to do some testing.
