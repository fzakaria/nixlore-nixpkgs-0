From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.10.0 -> 2.12.0
Date: Sat, 31 Oct 2026 16:39:52 +0000
Message-ID: <580569.rc4432459088@nixpkgs.nixlore.dev>
In-Reply-To: <580569.rc4429733930@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev> <580569.rc4429733930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569#discussion_r4432459088
X-GitHub-Login: staticdev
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

I updated the module comment to explain the current UDP bind requirement, and amended the commit message with the full TCP/UDP rationale and upstream issue reference.
