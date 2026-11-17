From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Tue, 17 Nov 2026 07:38:33 +0000
Message-ID: <568938.rc4596640657@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4596640657
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/default.nix b/nixos/modules/services/networking/liberaforms/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    ./reverse-proxy.nix
> +  ];
> +
> +  options.services.liberaforms = {
> +    enable = lib.mkEnableOption "LiberaForms";
> +    package = lib.mkPackageOption pkgs "liberaforms" { };
> +
> +    port = lib.mkOption {

It doesn't look like `port` option is used to actually configure liberaforms port - I can see it used only for reverse proxy configuration and for firewall.
