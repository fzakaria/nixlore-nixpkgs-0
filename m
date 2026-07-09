From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/labgrid/exporter: init
Date: Thu, 09 Jul 2026 08:24:20 +0000
Message-ID: <528949.rc3550069175@nixpkgs.nixlore.dev>
In-Reply-To: <528949.rc3507285244@nixpkgs.nixlore.dev>
References: <528949@nixpkgs.nixlore.dev> <528949.rc3507285244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528949#discussion_r3550069175
X-GitHub-Login: Emantor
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

The usage `mainProgram` is not the correct choice here, labgrid ships three programs which are individual applications and are used per usecase, there is no single main program in the package.
