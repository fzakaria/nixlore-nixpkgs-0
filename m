From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/labgrid/exporter: init
Date: Thu, 02 Jul 2026 05:23:29 +0000
Message-ID: <528949.rc3510656418@nixpkgs.nixlore.dev>
In-Reply-To: <528949.rc3507285244@nixpkgs.nixlore.dev>
References: <528949@nixpkgs.nixlore.dev> <528949.rc3507285244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528949#discussion_r3510656418
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/labgrid/exporter.nix b/nixos/modules/services/development/labgrid/exporter.nix
> @@ -0,0 +1,198 @@
> [...]
> +    systemd.services.labgrid-exporter = {
> +      after = [ "network-online.target" ];
> +      description = "Labgrid Exporter";
> +      path = cfg.extraPackages;
> +      serviceConfig = {
> +        Environment = ''"PYTHONUNBUFFERED=1"'';
> +        ExecStart = ''
> +          ${lib.getBin cfg.package}/bin/labgrid-exporter \

Because labgrid does not specify a mainprogram, yet.
I'll open a PR.
