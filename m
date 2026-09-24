From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: enforce Automation/AI policy for commit attribution
Date: Thu, 24 Sep 2026 01:26:59 +0000
Message-ID: <566358.rc4088908758@nixpkgs.nixlore.dev>
In-Reply-To: <566358.patch.00f01700804e@nixpkgs.nixlore.dev>
References: <566358@nixpkgs.nixlore.dev> <566358.patch.00f01700804e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566358#discussion_r4088908758
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -220,3 +221,80 @@ async function checkCommitMetadata({ commits, core }) {
> [...]
> +  if (context.eventName === 'pull_request_target') {
> +    await github.rest.issues.createComment({
> +      ...context.repo,
> +      issue_number: pull_number,
> +      body:
> +        'This pull request was automatically closed because it violates the ' +
> +        '[Nixpkgs Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency). ' +
> +        'Please review the policy before reopening it.',

Otherwise people could reopen (hopefully with the intent to make the needed changes) only to have the PR auto-closed again.

```suggestion
        'Please review the policy and make the necessary changes before reopening it.',
```
