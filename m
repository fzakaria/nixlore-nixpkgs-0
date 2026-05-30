From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-elasticsearch-exporter: init
Date: Sat, 30 May 2026 00:22:09 +0000
Message-ID: <525622.rc3327580589@nixpkgs.nixlore.dev>
In-Reply-To: <525622.patch.7195e583ce61@nixpkgs.nixlore.dev>
References: <525622@nixpkgs.nixlore.dev> <525622.patch.7195e583ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525622#discussion_r3327580589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/elasticsearch.nix b/nixos/modules/services/monitoring/prometheus/exporters/elasticsearch.nix
> @@ -0,0 +1,60 @@
> [...]
> +    };
> +  };
> +  serviceOpts = {
> +    serviceConfig = {
> +      EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +      ExecStart = escapeSystemdExecArgs (
> +        [
> +          "${pkgs.prometheus-elasticsearch-exporter}/bin/elasticsearch_exporter"

We should add a package option
