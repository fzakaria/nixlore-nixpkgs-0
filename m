From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: generate source metadata from the Grafana API
Date: Tue, 20 Oct 2026 12:54:17 +0000
Message-ID: <575835.rc4325149112@nixpkgs.nixlore.dev>
In-Reply-To: <575835.rc4310527550@nixpkgs.nixlore.dev>
References: <575835@nixpkgs.nixlore.dev> <575835.rc4310527550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575835#discussion_r4325149112
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
> @@ -1,45 +1,63 @@
> [...]
> +      ][]
> +    | .[0] as $package
> +    | select($packages | has($package))
> +    | @tsv
> +  ' <<<"$packages")" || return
> +  readonly platforms
> +
> +  if [[ -n "$platforms" ]]; then

Yeah, IMO we should always reflect all of the available options returned by the API in the toml file and any logic for which one to use can live inside `grafanaPlugin`.
