From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: set default package version to 1.8
Date: Tue, 13 Jan 2026 16:04:31 +0000
Message-ID: <476894.rc2687065908@nixpkgs.nixlore.dev>
In-Reply-To: <476894.rc2682833241@nixpkgs.nixlore.dev>
References: <476894@nixpkgs.nixlore.dev> <476894.rc2682833241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476894#discussion_r2687065908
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

the check for 24.11 can be removed, but the rest of the logic has to remain until the `kanidm` package without version pinning will be removed in 26.11. because otherwise it would break for people with a stateVersion pre 24.11
