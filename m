From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: set maintainer labels from latest maintainer map
Date: Fri, 31 Oct 2025 23:02:52 +0000
Message-ID: <457243.rc2482887626@nixpkgs.nixlore.dev>
In-Reply-To: <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
References: <457243@nixpkgs.nixlore.dev> <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457243#discussion_r2482887626
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -177,21 +261,44 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> -
>        const evalLabels = JSON.parse(
>          await readFile(`${pull_number}/changed-paths.json`, 'utf-8'),
>        ).labels
>  
> +      // TODO: Get "changed packages" information from list of changed by-name files
> +      // in addition to just the Eval results, to make this work for these packages
> +      // when Eval results have expired as well.

Great idea!
