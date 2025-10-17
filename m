From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add muc_notifications module support
Date: Fri, 17 Oct 2025 14:25:54 +0000
Message-ID: <434574.rc2440215938@nixpkgs.nixlore.dev>
In-Reply-To: <434574.patch.3036333bb986@nixpkgs.nixlore.dev>
References: <434574@nixpkgs.nixlore.dev> <434574.patch.3036333bb986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434574#discussion_r2440215938
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -541,7 +542,9 @@ let
>          ${lib.concatStringsSep "\n  " (
>            lib.mapAttrsToList (name: val: optionalString val "${toLua name};") cfg.modules
>          )}
> -        ${lib.concatStringsSep "\n" (map (x: "${toLua x};") cfg.package.communityModules)}
> +        ${lib.concatStringsSep "\n" (
> +          map (x: "${toLua x};") (lib.filter (n: n != "muc_notifications") cfg.package.communityModules)

You can replace the composition of filter, map with just a fold instead of doing multiple iterations. It would also be better to prep for a list of modules that might be excluded in the future. 

I would also defer to @SuperSandro2000 who appears to actually be using this module (I moved to Ejabberd a few years back).
