From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.10.0 -> 2.12.0
Date: Sat, 31 Oct 2026 01:06:55 +0000
Message-ID: <580569.rc4429733930@nixpkgs.nixlore.dev>
In-Reply-To: <580569.patch.3815901c1aa4@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev> <580569.patch.3815901c1aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569#discussion_r4429733930
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -129,8 +129,8 @@ in
>            "AF_INET"
>            "AF_INET6"
>          ];
> -        SocketBindDeny = "any";
> -        SocketBindAllow = toString cfg.port;
> +        # Live share links and cloudflared's metrics and QUIC sockets need
> +        # dynamically allocated ports, so binding cannot be limited to cfg.port.

Personally, I am not a fan of comments that explain code that was _removed_ (a reader looking at this comment will be confused about what the comment is referring to). I think these details should go into the commit message instead.

---

I've checked what makes us do it.

- [cloudflared QUIC doesn't allow picking ports by policy of the project](https://github.com/cloudflare/cloudflared/issues/1157) so unless we switch the transport to HTTP/2, we can't avoid full bind permissions for UDP ports.
- Aurral also picks :0 random port for metrics and share links. These could be patched in aurral, which would allow us to retain `SocketBindDeny = "tcp"` at least.

I am not saying you have to do it, just documenting why we will need to relax permissions here unless some upstream work is done. (And even if it's done, it won't save us from UDP relaxed.)
