From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: fix versioning
Date: Tue, 04 Nov 2025 00:46:12 +0000
Message-ID: <458287.rc2488278487@nixpkgs.nixlore.dev>
In-Reply-To: <458287.patch.5bf4fe545840@nixpkgs.nixlore.dev>
References: <458287@nixpkgs.nixlore.dev> <458287.patch.5bf4fe545840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458287#discussion_r2488278487
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/update.sh b/pkgs/by-name/cl/clickhouse/update.sh
> @@ -0,0 +1,78 @@
> [...]
> +}
> +
> +fname="$1"
> +echoerr "Working on $fname"
> +shift
> +
> +# Fetch latest tags from the repo, leave only stable and lts, use version sort in reverse order.
> +all_tags=$(curl -s https://api.github.com/repos/ClickHouse/ClickHouse/tags \

This should expand `GITHUB_TOKEN` where available (see my latest `prometheus` PR) - presumably the NixOS infra has one set with all the API calls it's doing.
