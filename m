From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add muc_notifications module support
Date: Tue, 02 Dec 2025 23:26:05 +0000
Message-ID: <434574.rc2583112373@nixpkgs.nixlore.dev>
In-Reply-To: <434574.rc2582134499@nixpkgs.nixlore.dev>
References: <434574@nixpkgs.nixlore.dev> <434574.rc2582134499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434574#discussion_r2583112373
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -8,6 +8,11 @@
>  with lib;
>  let
>    cfg = config.services.prosody;
> +  communityModulesToEnable =
> +    let
> +      componentSpecificModules = [ "muc_notifications" ];
> +    in
> +    lib.filter (mod: !(lib.elem mod componentSpecificModules)) cfg.package.communityModules;

Sorry, I thought `communityModulesToEnable` might be useful as a list of modules somewhere else in the future.
Fixed.
