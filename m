From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafanaPlugins.grafana-sentry-datasource: init at 2.2.1
Date: Mon, 01 Sep 2025 10:13:05 +0000
Message-ID: <435972.rc2313526248@nixpkgs.nixlore.dev>
In-Reply-To: <435972.patch.d70cd3cde64a@nixpkgs.nixlore.dev>
References: <435972@nixpkgs.nixlore.dev> <435972.patch.d70cd3cde64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435972#discussion_r2313526248
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix
> @@ -0,0 +1,18 @@
> +{ grafanaPlugin, lib }:
> +
> +grafanaPlugin {
> +  pname = "grafana-sentry-datasource";
> +  version = "2.2.1";
> +  zipHash = {
> +    x86_64-linux = "sha256-6pjBUqUHXLLgFzfal/OKsMBVlVXxuRglOj3XRnnduRY=";

This is wrong:

```
❯ nix-build -A grafanaPlugins.grafana-sentry-datasource
these 2 derivations will be built:
  /nix/store/7431z4srgwn9x1ksrix8vyjy7na3ll5b-grafana-sentry-datasource-2.2.1-x86_64-linux.zip.drv
  /nix/store/zdpsi10y4p5rbkbwifganrs9ijky5yd7-grafana-sentry-datasource-2.2.1.drv
building '/nix/store/7431z4srgwn9x1ksrix8vyjy7na3ll5b-grafana-sentry-datasource-2.2.1-x86_64-linux.zip.drv'...

trying https://grafana.com/api/plugins/grafana-sentry-datasource/versions/2.2.1/download?os=linux&arch=amd64
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   216  100   216    0     0   2316      0 --:--:-- --:--:-- --:--:--  2322
100 8772k    0 8772k    0     0  13.5M      0 --:--:-- --:--:-- --:--:-- 22.8M
error: hash mismatch in fixed-output derivation '/nix/store/7431z4srgwn9x1ksrix8vyjy7na3ll5b-grafana-sentry-datasource-2.2.1-x86_64-linux.zip.drv':
        likely URL: https://grafana.com/api/plugins/grafana-sentry-datasource/versions/2.2.1/download?os=linux&arch=amd64
         specified: sha256-6pjBUqUHXLLgFzfal/OKsMBVlVXxuRglOj3XRnnduRY=
            got:    sha256-QQSMjQcxQ38NY1PGgPYbp1Dd/1S7LXQq+faTW177mPI=
error: 1 dependencies of derivation '/nix/store/zdpsi10y4p5rbkbwifganrs9ijky5yd7-grafana-sentry-datasource-2.2.1.drv' failed to build
```
