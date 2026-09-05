From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Sat, 05 Sep 2026 00:38:34 +0000
Message-ID: <552984.rc3938840719@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3938840719
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,177 @@
> [...]
> +{
> +  options = {
> +    services.aurral = {
> +      enable = lib.mkEnableOption "Aurral is the Lidarr companion for self-hosted music discovery";
> +
> +      package = lib.mkPackageOption pkgs "aurral" { };
> +
> +      directories = lib.mkOption {

Use `externalPath` since `path` allows in-store paths.
