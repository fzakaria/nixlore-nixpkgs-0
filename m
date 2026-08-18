From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 18 Aug 2026 06:55:14 +0000
Message-ID: <552984.rc3801715947@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3801512408@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3801512408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3801715947
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,171 @@
> [...]
> +  options = {
> +    services.aurral = {
> +      enable = lib.mkEnableOption "Aurral is the Lidarr companion for self-hosted music discovery";
> +
> +      package = lib.mkPackageOption pkgs "aurral" { };
> +
> +      directories = lib.mkOption {
> +        type = lib.types.listOf lib.types.path;

If this is in order to allow for use of prefixes in the `BindPaths` directive, I think the description should be expanded to reveal this as more than an implementation detail. Maybe point to `{man}\`systemd.exec(5)\`` and add an `example` as well.

Probably doesn't need to be `either`-ed with `path` since the entire nix store is passed into the chroot environment.
