From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exegol: 5.1.2 -> 5.1.8
Date: Sat, 03 Jan 2026 07:27:58 +0000
Message-ID: <476131.c3706859738@nixpkgs.nixlore.dev>
In-Reply-To: <476131@nixpkgs.nixlore.dev>
References: <476131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476131#issuecomment-3706859738
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package built by this PR is **not functional** at the moment:

```shell
$ exegol version
Mandatory dependencies are missing: No module named 'supabase_auth'
Please install them with: python3 -m pip install --upgrade -r requirements.txt
```

This comes from an upstream refactor of the Supabase Python ecosystem: parts of what used to be provided under the old layout are now split into separate distributions/modules. In particular, Exegol now expects the **`supabase-auth`** distribution (import name: `supabase_auth`) and also relies on the **Supabase Functions** client (import name: `supabase_functions`).

Nixpkgs is missing `supabase-auth` on the target branch, which makes `exegol version` fail with `ModuleNotFoundError: supabase_auth`. PR **#476518** adds `python3Packages.supabase-auth` (import name `supabase_auth`) and should resolve this missing dependency once available.

For the Functions dependency: while nixpkgs already provides `python3Packages.supafunc` (and `supabase-functions` may currently be wired as an alias to it), upstream has deprecated `supafunc` in favor of the **`supabase-functions`** distribution with import name **`supabase_functions`**. PR **#476532** adds `python3Packages.supabase-functions` (import name `supabase_functions`) to match upstream naming and avoid import failures for consumers expecting `supabase_functions`.
