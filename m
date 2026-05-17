From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: allow downstream overrides
Date: Sun, 17 May 2026 16:32:15 +0000
Message-ID: <521148.rc3255017751@nixpkgs.nixlore.dev>
In-Reply-To: <521148.patch.267e84e08b2e@nixpkgs.nixlore.dev>
References: <521148@nixpkgs.nixlore.dev> <521148.patch.267e84e08b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521148#discussion_r3255017751
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -696,6 +696,7 @@ mapAliases {
>    fabs = throw "'fabs' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
>    fancontrol-gui = throw "'fancontrol-gui' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
>    fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
> +  fastfetchMinimal = fastfetch.minimal; # Added 2026-05-18

I think we should use `warnAlias` here (see the line below for example), so we can later convert this into a `throw` and eventually remove the alias.
