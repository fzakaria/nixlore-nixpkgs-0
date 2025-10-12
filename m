From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Sun, 12 Oct 2025 17:52:09 +0000
Message-ID: <444225.c3395080249@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3395080249
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably won't bother proving https://github.com/NixOS/nixpkgs/pull/445695#issuecomment-3394001719 again until ibis-framework is released with `duckdb>=1.4` support unless there's a reason to break it. Any other strategy for triaging the (transitive) deps impacted by this PR @GaetanLepage?

There's a commit we could cherry-pick onto another PR to fix sqlglot now that numpy and pandas are not required deps of duckdb-python here https://github.com/cameronraysmith/nixpkgs/commit/c9e7354d91a7cb8c5eee1a52202e898d57bdf58e, but there are a host of failures due to transitive dependence via ibis-framework that are more related to waiting for them to catch up to duckdb 1.4 than any other reasonable workaround.
