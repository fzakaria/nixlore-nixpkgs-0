From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Wed, 17 Sep 2025 20:46:06 +0000
Message-ID: <443620.rc2356747009@nixpkgs.nixlore.dev>
In-Reply-To: <443620.rc2355099323@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev> <443620.rc2355099323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620#discussion_r2356747009
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -95,25 +95,16 @@ def dataframe_to_markdown(df: pd.DataFrame) -> str:
> [...]
> +            row["metric"],
> +            # Check for no change and NaN in p_value/t_stat
> +            *[None if np.isnan(val) or np.allclose(val, 0) else val for val in row[1:]],
> +        ]
> +        for _, row in df.iterrows()
> +    ]
> +
> +    return tabulate(table, headers, tablefmt="github", floatfmt=",.3f", intfmt=",", missingval="-")

I've reverted to nothing (internationally accepted as "bleh but OK") instead of the various schemes cooked up to make numbers scannable by humans.
