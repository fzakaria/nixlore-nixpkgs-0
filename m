From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Fri, 21 Aug 2026 01:24:39 +0000
Message-ID: <524420.rc3826592112@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3826592112
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,333 @@
> [...]
> +
> +    package = mkPackageOption pkgs "pelican-panel" { };
> +
> +    openFirewall = mkEnableOption "firewall rules for Pelican";
> +
> +    domain = mkOption {
> +      type = types.str;
> +      description = "the domain where the users access the panel. must be reachable from the wings nodes.";

```suggestion
      type = with types; nullOr str;
      description = "the domain where the users access the panel. must be reachable from the wings nodes.";
      example = "https://panel.example.com";
```

Domain edits 1, change type to allow null and add example.
