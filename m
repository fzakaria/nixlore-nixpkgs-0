From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Sun, 27 Jul 2025 07:40:02 +0000
Message-ID: <428674.rc2233831446@nixpkgs.nixlore.dev>
In-Reply-To: <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2233831446
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/opengist.nix b/nixos/modules/services/development/opengist.nix
> @@ -0,0 +1,194 @@
> [...]
> +    services.opengist = {
> +      enable = lib.mkEnableOption "Opengist";
> +
> +      package = lib.mkPackageOption pkgs "opengist" { };
> +
> +      environmentFiles = lib.mkOption {
> +        type = lib.types.listOf lib.types.path;
> +        default = [ ];

Will the service function properly if this stays `[]`? If not, probably best to add an assertion :)
