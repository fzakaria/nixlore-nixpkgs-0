From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 07 Nov 2026 15:17:27 +0000
Message-ID: <552946.rc4502431891@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4502431891
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,322 @@
> [...]
> +  stateDir = lib.removePrefix "/var/lib/" cfg.dataDir;
> +  useStateDirectory = lib.hasPrefix "/var/lib/" cfg.dataDir;
> +in
> +{
> +  options.services.jellystat = {
> +    enable = lib.mkEnableOption "Jellystat statistics service for Jellyfin";
> +
> +    package = lib.mkOption {

`lib.mkPackageOption` covers the options here.
https://noogle.dev/f/lib/mkPackageOption/
```suggestion
    package = lib.mkPackageOption pkgs "jellystat";
```
