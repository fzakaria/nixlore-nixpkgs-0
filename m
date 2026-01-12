From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: set default package version to 1.8
Date: Mon, 12 Jan 2026 21:18:40 +0000
Message-ID: <476894.rc2683942625@nixpkgs.nixlore.dev>
In-Reply-To: <476894.rc2682833241@nixpkgs.nixlore.dev>
References: <476894@nixpkgs.nixlore.dev> <476894.rc2682833241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476894#discussion_r2683942625
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -865,7 +865,9 @@ in
>      services.kanidm.package =
>        let
>          pkg =
> -          if lib.versionAtLeast config.system.stateVersion "24.11" then
> +          if lib.versionAtLeast config.system.stateVersion "26.05" then

i just checked when [kanidm_1_4 was removed](https://github.com/NixOS/nixpkgs/blob/d70c9b0ea4a3047d0a9d2cc4d4a2ce38f136a9d0/pkgs/top-level/aliases.nix#L818C1-L818C103) and it turns out nobody on 26.05 could have run it without explicitly overriding it themselves. so doing it for 26.05 won't actually break anything.
