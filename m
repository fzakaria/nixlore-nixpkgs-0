From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.influxdb: init at 13.1.7
Date: Fri, 09 Oct 2026 19:23:55 +0000
Message-ID: <572149.rc4233778961@nixpkgs.nixlore.dev>
In-Reply-To: <572149@nixpkgs.nixlore.dev>
References: <572149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572149#discussion_r4233778961
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-influxdb-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-influxdb-datasource/default.nix
> @@ -0,0 +1,13 @@
> +{ grafanaPlugin, lib }:
> +
> +grafanaPlugin {
> +  pname = "grafana-influxdb-datasource";

I believe this needs to be `influxdb` (https://grafana.com/grafana/plugins/influxdb/), getting a 404:

```
❯ ~/Projects/nixpkgs-2 push-tvtplrsmtopl → nix-build -A grafanaPlugins.grafana-influxdb-datasource 
these 2 derivations will be built:
  /nix/store/1cgkhwfcdn0dwn8v866h20yhw6l73n0v-grafana-influxdb-datasource-13.1.7.zip.drv
  /nix/store/7npyb8ji29dzdidr3yh22p11mvm3dn96-grafana-influxdb-datasource-13.1.7.drv
building '/nix/store/1cgkhwfcdn0dwn8v866h20yhw6l73n0v-grafana-influxdb-datasource-13.1.7.zip.drv'...
structuredAttrs is enabled

trying https://grafana.com/api/plugins/grafana-influxdb-datasource/versions/13.1.7/download
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download grafana-influxdb-datasource-13.1.7.zip from any mirror
error: builder for '/nix/store/1cgkhwfcdn0dwn8v866h20yhw6l73n0v-grafana-influxdb-datasource-13.1.7.zip.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/7npyb8ji29dzdidr3yh22p11mvm3dn96-grafana-influxdb-datasource-13.1.7.drv' failed to build

```
