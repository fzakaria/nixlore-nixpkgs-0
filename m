From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 01 Nov 2026 13:51:40 +0000
Message-ID: <524420.rc4435913549@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4435913549
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,356 @@
> [...]
> +in
> +{
> +  options.services.pelican-panel = {
> +    enable = mkEnableOption "Pelican Panel";
> +    enableTraefik = mkEnableOption "Traefik reverse proxy configuration for Pelican";
> +
> +    package = mkPackageOption pkgs "pelican-panel" { };
> +

```suggestion
    package = mkPackageOption pkgs "pelican-panel" { inherit (cfg) dataDir; };
    
    dataDir = mkOption {
      type = types.str;
      default = "/var/lib/pelican";
      description = "The data directory for pelican (should be the same as the from `services.pelican-wings.dataDir`.";
    };
```
I am not sure if it works like this with the package. You have to try it.
