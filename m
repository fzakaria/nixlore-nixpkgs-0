From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 30 May 2026 09:10:29 +0000
Message-ID: <524420.rc3328496738@nixpkgs.nixlore.dev>
In-Reply-To: <524420.r4395087061@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.r4395087061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3328496738
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/wings.nix b/nixos/modules/services/misc/wings.nix
> @@ -0,0 +1,110 @@
> [...]
> +  config,
> +  pkgs,
> +  ...
> +}:
> +with lib;
> +let
> +  cfg = config.services.wings;
> +in

`with lib;` is discouraged, see https://github.com/NixOS/nixpkgs/issues/208242
```suggestion
let
  cfg = config.services.wings;
  inherit (lib) mkEnableOption mkPackageOption mkOption types mkIf;
in
```
