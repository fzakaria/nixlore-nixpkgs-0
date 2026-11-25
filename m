From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Wed, 25 Nov 2026 08:32:58 +0000
Message-ID: <568938.rc4692257584@nixpkgs.nixlore.dev>
In-Reply-To: <568938.rc4596640657@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.rc4596640657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4692257584
X-GitHub-Login: eljamm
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

From what I can tell, liberaforms is [meant to be run behind a reverse proxy](https://codeberg.org/LiberaForms/server/src/branch/main/docs/INSTALL.md#web-server), which is why it [doesn't expose a port setting](https://codeberg.org/LiberaForms/server/src/branch/main/dotenv.example). But we can change [which port gunicorn binds to](https://codeberg.org/LiberaForms/server/src/branch/main/docs/INSTALL.md#debugging).
