From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sat, 20 Jun 2026 22:16:35 +0000
Message-ID: <509610.rc3447582444@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3447582444
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,352 @@
> [...]
> +    enable = lib.mkEnableOption "autokuma";
> +    package = lib.mkPackageOption pkgs "autokuma" { };
> +
> +    dockerAddToGroups = lib.mkOption {
> +      description = "Whether to automaitcally add autokuma user to docker/podman group if docker/podman is enabled.";
> +      default = true;
> +      type = lib.types.bool;
> +    };

As mentioned earlier, I don't think we want this, we probably should make it the responsibility of the module consumer to manage socket permissions using either systemd or groups.
