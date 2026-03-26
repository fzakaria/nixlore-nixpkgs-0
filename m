From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 18:53:52 +0000
Message-ID: <498942.rc2997031809@nixpkgs.nixlore.dev>
In-Reply-To: <498942.patch.3757b61622b8@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.patch.3757b61622b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2997031809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shelfmark.nix b/nixos/modules/services/misc/shelfmark.nix
> @@ -0,0 +1,148 @@
> [...]
> +{
> +  options.services.shelfmark = {
> +
> +    enable = lib.mkEnableOption "Shelfmark, a self-hosted book and audiobook search and download interface";
> +
> +    package = lib.mkPackageOption pkgs "shelfmark" { };
> +
> +    host = lib.mkOption {

```suggestion
    environment = lib.mkOption {
      type = types.submodule {
        freeformType = lib.types.attrsOf lib.types.str;
        options = {
          FLASK_HOST = lib.mkOption {
```
