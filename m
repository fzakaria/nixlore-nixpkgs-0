From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 16:54:28 +0000
Message-ID: <435596.rc2291638757@nixpkgs.nixlore.dev>
In-Reply-To: <435596.rc2291634062@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.rc2291634062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2291638757
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -51,6 +51,107 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +    if (candidates.every(({ branch }) => branch !== base.ref)) {
> +      const current = await mergeBase(classify(base.ref))
> +      const body = [
> +        `The PR's base branch is set to \`${current.branch}\`, but ${current.commits === 10000 ? 'at least 10000' : current.commits - real.commits} commits from the \`${real.branch}\` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:`,
> +        `- If the changes should go to the \`${real.branch}\` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).`,
> +        `- If the changes should go to the \`${current.branch}\` branch, rebase your PR onto the correct merge-base:`,
> +        '  ```bash',
> +        `  # git rebase --onto \$(git merge-base upstream/${current.branch} HEAD) \$(git merge-base upstream/${real.branch} HEAD)`,

In my testing it makes no difference:


```js
> const world = "earth"
undefined

> `hello ${world}`
"hello earth"

> `hello $(world)`
"hello $(world)"

> `hello \$(world)`
"hello $(world)" 
```
