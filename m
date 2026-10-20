From: "jgopel" <jgopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: generate source metadata from the Grafana API
Date: Tue, 20 Oct 2026 13:04:18 +0000
Message-ID: <575835.rc4325247069@nixpkgs.nixlore.dev>
In-Reply-To: <575835.rc4310527550@nixpkgs.nixlore.dev>
References: <575835@nixpkgs.nixlore.dev> <575835.rc4310527550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575835#discussion_r4325247069
X-GitHub-Login: jgopel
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

Thanks for the feedback here guys - give me a little bit to put some polish on the local changes and I'll get this updated.
