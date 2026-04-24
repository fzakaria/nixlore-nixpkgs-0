From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: default `useEmbeddedBitmaps` to `true` on 26.05
Date: Fri, 24 Apr 2026 11:10:19 +0000
Message-ID: <454989.rc3137284051@nixpkgs.nixlore.dev>
In-Reply-To: <454989.patch.93788c99a628@nixpkgs.nixlore.dev>
References: <454989@nixpkgs.nixlore.dev> <454989.patch.93788c99a628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454989#discussion_r3137284051
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -518,7 +518,8 @@ in
>  
>          useEmbeddedBitmaps = lib.mkOption {
>            type = lib.types.bool;
> -          default = false;
> +          default = lib.versionAtLeast config.system.stateVersion "26.05";
> +          defaultText = lib.literalExpression "lib.versionAtLeast config.system.stateVersion \"26.05\"";

This is an inappropriate use of `system.stateVersion`.

The `system.stateVersion` option should only be used to prevent ***state***ful data from being misinterpreted or broken by update to a package producing and consuming such stateful data. The prime example is an RDBMS, like postgreSQL.
