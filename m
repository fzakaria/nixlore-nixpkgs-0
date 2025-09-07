From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: fix descriptions
Date: Sun, 07 Sep 2025 02:12:49 +0000
Message-ID: <440802.rc2328443101@nixpkgs.nixlore.dev>
In-Reply-To: <440802.patch.aeccb199070a@nixpkgs.nixlore.dev>
References: <440802@nixpkgs.nixlore.dev> <440802.patch.aeccb199070a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440802#discussion_r2328443101
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -47,10 +47,11 @@ in
> [...]
>      services.desktopManager.cosmic = {
> -      enable = lib.mkEnableOption "Enable the COSMIC desktop environment";
> +      enable = lib.mkEnableOption "COSMIC desktop environment";
>  
> -      showExcludedPkgsWarning = lib.mkEnableOption "Disable the warning for excluding core packages." // {
> +      showExcludedPkgsWarning = lib.mkEnableOption "" // {
>          default = true;
> +        description = "Whether to disable the warning for excluding core packages.";

I feel like this should probably just be
```suggestion
      showExcludedPkgsWarning = lib.mkEnableOption "the warning for excluding core packages" // {
        default = true;
```
