From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nsswitch: fix subid handling, add gshadow database
Date: Wed, 09 Dec 2026 00:47:17 +0000
Message-ID: <566612.rc4849987668@nixpkgs.nixlore.dev>
In-Reply-To: <566612.rc4846959585@nixpkgs.nixlore.dev>
References: <566612@nixpkgs.nixlore.dev> <566612.rc4846959585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566612#discussion_r4849987668
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -98,42 +104,31 @@
> [...]
> -          List of subuid entries to configure in {file}`/etc/nsswitch.conf`.
> -
> -          Note that "files" is always prepended.
> +          The subid entry to configure in {file}`/etc/nsswitch.conf`.
> +          This option is understood by the `new{u,g}idmap` programs.
>  
> -          This option only takes effect if nscd is enabled.
> +          Unlike the other nsswitch options, this only accepts a single entry.

Hmm, why don't you think it's valuable? I think it's useful to note that the subid (and the sudoers) nss entries aren't handled by libc.
