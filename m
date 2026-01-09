From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 09 Jan 2026 08:26:56 +0000
Message-ID: <475423.rc2675288136@nixpkgs.nixlore.dev>
In-Reply-To: <475423.rc2675144473@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.rc2675144473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2675288136
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -249,34 +495,23 @@ in
> [...]
> -      wantedBy = [ "ncps.service" ];
> -      before = [ "ncps.service" ];
> -    };
> +    systemd.tmpfiles.settings.ncps =
> +      let
> +        perms = {
> +          group = "ncps";
> +          mode = "0755";

For the principle of least privilege I would say yes. Moreover I can't see any reason for adding an user to the `ncps` group to let it directly read those paths, but I may be wrong so please tell me if there is a sensible scenario.

However not the end of the world if you want to leave `0755`.
