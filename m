From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add muc_notifications module support
Date: Tue, 02 Dec 2025 17:14:38 +0000
Message-ID: <434574.rc2582134499@nixpkgs.nixlore.dev>
In-Reply-To: <434574.patch.3036333bb986@nixpkgs.nixlore.dev>
References: <434574@nixpkgs.nixlore.dev> <434574.patch.3036333bb986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434574#discussion_r2582134499
X-GitHub-Login: toastal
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

Using `filter` + later `map`, the list is being operated on twice. You want to avoid extra iterations in functional programming using either either a `fold` or more efficiently \*hand-waving about Nix performance specifics\* `concatMap`.
