From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 01 Nov 2026 14:03:34 +0000
Message-ID: <524420.rc4435951177@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4435951177
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,147 @@
> [...]
> +in
> +{
> +  options.services.pelican-wings = {
> +    enable = mkEnableOption "Pelican Wings daemon";
> +    enableTraefik = mkEnableOption "Traefik reverse proxy configuration for Wings";
> +
> +    package = mkPackageOption pkgs "pelican-wings" { };
> +

```suggestion
    package = mkPackageOption pkgs "pelican-wings" { };

    dataDir = mkOption {
      type = types.str;
      default = "/var/lib/pelican";
      description = "The data directory for pelican (should be the same as the from `services.pelican-panel.dataDir`.";
    };
```
