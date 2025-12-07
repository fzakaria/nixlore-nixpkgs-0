From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Sun, 07 Dec 2025 02:30:16 +0000
Message-ID: <445841.c3621507042@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#issuecomment-3621507042
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commit message should say 3.13.1, not 3.13.0.

Thanks, fixed in my local version.

> Also, please remove pip and hatch-vcs from build-system. Add the former to pythonRemoveDeps.

I believe `pip` is actually used at runtime when gathering a dependency tree in `snow snowpark package` commands ([doc](https://docs.snowflake.com/en/developer-guide/snowflake-cli/snowpark/upload)). It was purposefully added in 2.1.2 version ([commit](https://github.com/snowflakedb/snowflake-cli/commit/2247d205f14bdcdd1e1acffcf40746ac18d155fb)). [Link to an example usage in the repo](https://github.com/snowflakedb/snowflake-cli/blob/main/src/snowflake/cli/_plugins/snowpark/package_utils.py#L200).

According to [the doc](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md):

> In general you should always use pythonRelaxDeps, because pythonRemoveDeps will convert build errors into runtime errors. However pythonRemoveDeps may still be useful in exceptional cases, and also to remove dependencies wrongly declared by upstream (for example, declaring black as a runtime dependency instead of a dev dependency).

Was that("remove dependencies wrongly declared by upstream")  the reason you suggested this change or Is there a different reason for using `pythonRemoveDeps` here?

--- 
Given that pip is actually used by the upstream code, but it is not used to build the project, should I:

1. Remove `pip` from `build-system`, add it to `pythonRemoveDeps` (the suggestion)
2. Remove `pip` from `build-system`, add it to `dependencies` so it's used at runtime,
3. Just remove it from `build-system

I tried option number 1 and `nixpkgs-review` was happy, but the relevant tests could be disabled in the nixpkgs package since they require network.
