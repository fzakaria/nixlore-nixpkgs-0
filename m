From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyroscope: init
Date: Tue, 16 Sep 2025 20:52:57 +0000
Message-ID: <434658.rc2353629529@nixpkgs.nixlore.dev>
In-Reply-To: <434658.rc2348349983@nixpkgs.nixlore.dev>
References: <434658@nixpkgs.nixlore.dev> <434658.rc2348349983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434658#discussion_r2353629529
X-GitHub-Login: kashw2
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

Similar to Grafana, Tempo, Mimir etc the port is set by `settings.http_port`, a config file or escaped shell arguments. Having a separate `http_listen_port` option outside of the idiomatic `settings.server.http_listen_port` would be cumbersome to maintain due to how it could be defined in multiple places (configuration, settings, shell / process args).

We could use assertions that prevent some of these clashes but I'd probably opt to do this similar to how the [Grafana Service](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/monitoring/grafana.nix) does it. I'll work on implementing some or all of the options exposed in https://grafana.com/docs/pyroscope/latest/configure-server/reference-configuration-parameters/#server
