From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: fix eval
Date: Thu, 27 Nov 2025 12:53:43 +0000
Message-ID: <465502.rc2568544948@nixpkgs.nixlore.dev>
In-Reply-To: <465502.patch.8188520c4211@nixpkgs.nixlore.dev>
References: <465502@nixpkgs.nixlore.dev> <465502.patch.8188520c4211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465502#discussion_r2568544948
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
> @@ -12,7 +12,10 @@ let
>        lib.mapAttrs' (k: v: lib.nameValuePair (lib.toLower k) v) attrs
>      );
>    oinkConfig = makeOinkConfig {
> -    global = cfg.settings;
> +    global = removeAttrs cfg.settings [

> The problem is that the module is toJSON-ing the entire settings option - and the "removed" options are part of that attrset - so it will always error. I don't know how this PR got accepted.

https://github.com/NixOS/nixpkgs/issues/465428#issuecomment-3584279551
