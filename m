From: "jgopel" <jgopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: generate source metadata from the Grafana API
Date: Tue, 20 Oct 2026 18:53:07 +0000
Message-ID: <575835.rc4328949018@nixpkgs.nixlore.dev>
In-Reply-To: <575835.rc4310527550@nixpkgs.nixlore.dev>
References: <575835@nixpkgs.nixlore.dev> <575835.rc4310527550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575835#discussion_r4328949018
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

Ok, this is overhauled - it is basically a fresh start, so you'll probably want to re-review from the top.
