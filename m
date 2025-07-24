From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Thu, 24 Jul 2025 19:54:20 +0000
Message-ID: <427541.rc2229448887@nixpkgs.nixlore.dev>
In-Reply-To: <427541.rc2228255018@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev> <427541.rc2228255018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#discussion_r2229448887
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -33,6 +33,42 @@ let
> [...]
> +       else
> +           # TODO: Do we need this? Should not the session always exist?
> +           echo "error: unknown session $1" 1>&2
> +           exit 1
> +       fi
> +     else
> +       # not a TTY session, but X11 or Wayland
> +       source ${dmcfg.sessionData.wrapper};

Fixed.
