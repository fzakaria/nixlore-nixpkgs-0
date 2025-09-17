From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Wed, 17 Sep 2025 18:10:09 +0000
Message-ID: <443620.rc2356339617@nixpkgs.nixlore.dev>
In-Reply-To: <443620.rc2355099323@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev> <443620.rc2355099323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620#discussion_r2356339617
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

> I'd prefer even more if we could get some better human readable rendering of those huge numbers.

I also prefer that. I did an hours work to integrate [pint](https://pint.readthedocs.io/en/stable/) and [pint-pandas](https://github.com/hgrecco/pint-pandas)  but I didn't yet end up with something that I felt was truly better on all fronts. 

I'd prefer to keep the Americanism until I do land that, since it appears it's just me running the scripts -- or revert it all in favor of keeping the unseparated numbers.
