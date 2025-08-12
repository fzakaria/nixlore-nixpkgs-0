From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linux_hardened: only provide latest LTS and latest stable version
Date: Tue, 12 Aug 2025 16:01:46 +0000
Message-ID: <432561.rc2270427144@nixpkgs.nixlore.dev>
In-Reply-To: <432561.patch.91f7851fb224@nixpkgs.nixlore.dev>
References: <432561@nixpkgs.nixlore.dev> <432561.patch.91f7851fb224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432561#discussion_r2270427144
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1197,6 +1197,22 @@ mapAliases {
>    '';
>    linux_latest_hardened = linuxPackages_latest_hardened;
>  
> +  # Added 2025-08-10
> +  linuxPackages_hardened = linuxKernel.packages.linux_hardened;

I think this will break `nixos/modules/profiles/hardened.nix` when `!enableAliases`; that should probably be fixed.

Another alternative would be to just [remove the profile](https://discourse.nixos.org/t/proposal-to-deprecate-the-hardened-profile/63081/5), which is probably overdue at this point…
