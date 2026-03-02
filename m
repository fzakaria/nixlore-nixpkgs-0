From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: use DynamicUser after 26.05
Date: Mon, 02 Mar 2026 15:12:04 +0000
Message-ID: <494338.rc2872991295@nixpkgs.nixlore.dev>
In-Reply-To: <494338.rc2872522328@nixpkgs.nixlore.dev>
References: <494338@nixpkgs.nixlore.dev> <494338.rc2872522328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494338#discussion_r2872991295
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -59,14 +59,20 @@ in
>        type = types.listOf types.str;
>        default = [ ];
>      };
> +    dynamicUser = lib.mkOption {
> +      description = "Whether to use dynamic user (true)";
> +      type = types.bool;
> +      default = lib.versionAtLeast config.system.stateVersion "26.05";

> Normally, users on nixos-unstable should have their `stateVersion` set to a version prior to 25.11. So users on nixos-unstable won't be automatically switched unless they manually set `dynamicUser`.

OK I see, sounds good. @SuperSandro2000 thinks this should default to `true` though, so I'm not sure how to continue.
