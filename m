From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Mon, 16 Mar 2026 13:04:31 +0000
Message-ID: <495256.rc2940253920@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2911965230@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2911965230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2940253920
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,142 @@
> [...]
> +in
> +{
> +  options.services.rsshub = {
> +    enable = lib.mkEnableOption "RSSHub service";
> +
> +    package = lib.mkPackageOption pkgs "rsshub" { };
> +
> +    user = lib.mkOption {

but why do we need to expose user and group names as options? do we really need this to be configurable? for my service `lauti` i dont need to manually set user or group https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/lauti.nix
