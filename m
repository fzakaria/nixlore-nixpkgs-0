From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqtt-exporter: 1.7.0 -> 1.8.1-1
Date: Sun, 10 Aug 2025 12:26:55 +0000
Message-ID: <432469.rc2265262421@nixpkgs.nixlore.dev>
In-Reply-To: <432469.rc2265259573@nixpkgs.nixlore.dev>
References: <432469@nixpkgs.nixlore.dev> <432469.rc2265259573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432469#discussion_r2265262421
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mqtt-exporter/package.nix b/pkgs/by-name/mq/mqtt-exporter/package.nix
> @@ -32,6 +32,16 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  disabledTests = [
> +    "test_expose_metrics__default"
> +    "test_expose_metrics__default_client_set_exposed"
> +    "test_expose_metrics__labels_from_user_properties"
> +    "test_parse_metrics__nested_with_dash_in_metric_name"
> +    "test_metrics_escaping"
> +    "test_parse_metrics__value_is_list"
> +    "test_normalize_prometheus_metric_name"

Seems all tests are disabled due to missing 'METRIC_NAME_RE' I think we need to fetch patch https://github.com/kpetremann/mqtt-exporter/pull/104/commits/edc0a274085f01ca095e33e73bcb8400e7fffedb
