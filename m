From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstfmt: drop
Date: Wed, 05 Nov 2025 09:14:53 +0000
Message-ID: <455686.rc2493621399@nixpkgs.nixlore.dev>
In-Reply-To: <455686.patch.4eec07e67d7e@nixpkgs.nixlore.dev>
References: <455686@nixpkgs.nixlore.dev> <455686.patch.4eec07e67d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455686#discussion_r2493621399
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1521,7 +1521,8 @@ mapAliases {
>    tt-rss-plugin-ff-instagram = throw "'tt-rss-plugin-ff-instagram' has been removed, as tt-rss was discontinued and removed"; # Added 2025-10-03
>    tt-rss-plugin-freshapi = throw "'tt-rss-plugin-freshapi' has been removed, as tt-rss was discontinued and removed"; # Added 2025-10-03
>    tvbrowser-bin = throw "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'"; # Converted to throw 2025-10-27
> -  typst-fmt = throw "'typst-fmt' has been renamed to/replaced by 'typstfmt'"; # Converted to throw 2025-10-27
> +  typst-fmt = typstfmt; # Added 2025-10-26

This is a regression. Please keep the converted `throw`, otherwise the script that upgrades aliases to throws will need to parse `typst-fmt` again.
