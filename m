From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Wed, 11 Mar 2026 01:54:37 +0000
Message-ID: <495256.rc2915414160@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2911965230@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2911965230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2915414160
X-GitHub-Login: Vonfry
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

DynamicUser has been enable already. Both `DynamicUser` and `User` are set, in which case systemd will generate temporary uid and gid for the given User and Group name.
