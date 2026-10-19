From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: generate source metadata from the Grafana API
Date: Mon, 19 Oct 2026 05:14:14 +0000
Message-ID: <575835.rc4310527550@nixpkgs.nixlore.dev>
In-Reply-To: <575835.patch.bad002042222@nixpkgs.nixlore.dev>
References: <575835@nixpkgs.nixlore.dev> <575835.patch.bad002042222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575835#discussion_r4310527550
X-GitHub-Login: avlnoir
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

It looks like the updater prefers platform-specific archives even when `any` is available. Since `meta.platforms` is now derived from `zipHash`, could this unintentionally drop support for platforms like `x86_64-darwin`?

Would it make sense to prefer `any` when available?
