From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rnsd: init
Date: Wed, 10 Jun 2026 15:42:02 +0000
Message-ID: <530406.rc3389620277@nixpkgs.nixlore.dev>
In-Reply-To: <530406.r4469357286@nixpkgs.nixlore.dev>
References: <530406@nixpkgs.nixlore.dev> <530406.r4469357286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530406#discussion_r3389620277
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rns.nix b/nixos/modules/services/networking/rns.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +      serviceConfig =
> +        let
> +          copyConfig = pkgs.writeShellApplication {
> +            name = "rnsd-copy-config-files";
> +            text = ''
> +              install -Dm644 ${cfg.configFile} ${cfg.dataDir}/config
> +              install -Dm644 ${cfg.transportIdentityFile} ${cfg.dataDir}/storage/transport_identity

644 feels way much too permissive. I'd do 400 or 600.
