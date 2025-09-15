From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyroscope: init
Date: Mon, 15 Sep 2025 09:10:47 +0000
Message-ID: <434658.rc2348349983@nixpkgs.nixlore.dev>
In-Reply-To: <434658.r3223587737@nixpkgs.nixlore.dev>
References: <434658@nixpkgs.nixlore.dev> <434658.r3223587737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434658#discussion_r2348349983
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/profiling/pyroscope.nix b/nixos/modules/services/profiling/pyroscope.nix
> @@ -0,0 +1,84 @@
> [...]
> +let
> +  cfg = config.services.pyroscope;
> +  settingsFormat = pkgs.formats.yaml { };
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.kashw2 ];
> +
> +  options.services.pyroscope = {

While the module works the way it is now, it would be more convenient if `http_listen_port` was exposed as an option (with 4040 as the default), and openFirewall was set up to open that port in the firewall.
