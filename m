From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linger-users: default to null, be explicit about null = imperative
Date: Mon, 10 Nov 2025 17:17:16 +0000
Message-ID: <460311.rc2511361753@nixpkgs.nixlore.dev>
In-Reply-To: <460311.patch.1d1980940288@nixpkgs.nixlore.dev>
References: <460311@nixpkgs.nixlore.dev> <460311.patch.1d1980940288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460311#discussion_r2511361753
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -463,17 +463,16 @@ let
>          linger = mkOption {
>            type = types.nullOr types.bool;
>            example = true;
> -          default = if versionOlder stateVersion "26.11" then false else null;
> -          defaultText = literalExpression "if lib.versionOlder config.system.stateVersion \"25.11\" then false else null";
> +          default = null;

We can also remove the let binding in L.135 that was introduced for the stateVersion.
