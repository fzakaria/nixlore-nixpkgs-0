From: "jmsuen" <jmsuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-discovery: init
Date: Tue, 04 Nov 2025 06:53:48 +0000
Message-ID: <457179.rc2488918321@nixpkgs.nixlore.dev>
In-Reply-To: <457179.rc2486318558@nixpkgs.nixlore.dev>
References: <457179@nixpkgs.nixlore.dev> <457179.rc2486318558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457179#discussion_r2488918321
X-GitHub-Login: jmsuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-discovery.nix b/nixos/modules/services/networking/syncthing-discovery.nix
> @@ -0,0 +1,95 @@
> [...]
> +{
> +  options.services.syncthing.discovery = {
> +    enable = mkEnableOption "Syncthing discovery service";
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "";
> +      example = "1.2.3.4";

Hello! Thank you for your suggestion. That makes sense — I’ve updated the line to `default = if cfg.http then "127.0.0.1" else "";`. According to the [upstream documentation](https://docs.syncthing.net/users/stdiscosrv.html), the command-line option `-listen=<address>` defaults to `:8443` (i.e., `0.0.0.0:8443`). In a reverse-proxy setup, `127.0.0.1:8443` is indeed more appropriate.
