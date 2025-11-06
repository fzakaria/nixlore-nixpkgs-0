From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: add hint about stuck GitHub
Date: Thu, 06 Nov 2025 13:09:44 +0000
Message-ID: <459122.rc2498912677@nixpkgs.nixlore.dev>
In-Reply-To: <459122.patch.d086c6c6b3f8@nixpkgs.nixlore.dev>
References: <459122@nixpkgs.nixlore.dev> <459122.patch.d086c6c6b3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459122#discussion_r2498912677
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -287,7 +287,12 @@ async function handleMerge({
> [...]
>        await react('ROCKET')
>        try {
> -        body.push(`:heavy_check_mark: ${await merge()} (#306934)`)
> +        body.push(
> +          `:heavy_check_mark: ${await merge()} (#306934)`,
> +          '',
> +          '> [!TIP]',
> +          '> Sometimes GitHub is stuck after enabling auto-merge. In this case, leave another approval to trigger the merge.',

```suggestion
          '> Sometimes GitHub gets stuck after enabling Auto Merge. In this case, leaving another approval should trigger the merge.',
```
