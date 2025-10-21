From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 18:08:01 +0000
Message-ID: <450864.rc2449261666@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449261666
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
> @@ -0,0 +1,83 @@
> [...]
> +  const sorted = Object.keys(result)
> +    .sort()
> +    // biome-ignore lint/performance/noAccumulatingSpread: We don't care about time complexity
> +    .reduce((acc, key) => ({ ...acc, [key]: result[key] }), {})
> +  const json = `${JSON.stringify(sorted, null, 2)}\n`
> +
> +  if (outFile != null) {
> +    await new Promise((cb) => writeFile(outFile, json, cb))

There are no performance implication to just use `writeFileSync`:


```suggestion
    writeFileSync(outFile, json)
```
