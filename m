From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/lint-commits: confirm Git names/emails are present
Date: Tue, 05 May 2026 06:31:18 +0000
Message-ID: <516199.rc3186445275@nixpkgs.nixlore.dev>
In-Reply-To: <516199.patch.4d776b467032@nixpkgs.nixlore.dev>
References: <516199@nixpkgs.nixlore.dev> <516199.patch.4d776b467032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516199#discussion_r3186445275
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -152,4 +165,59 @@ async function checkCommitMessages({ github, context, core, repoPath }) {
> [...]
> -module.exports = checkCommitMessages
> +/**
> + * @param {{
> + *  commits: Commit[],
> + *  core: import('@actions/core'),
> + * }} CheckGitFieldsProps
> + */
> +async function checkGitFields({ commits, core }) {

Would 
```suggestion
async function checkCommitFields({ commits, core }) {
```
or

```suggestion
async function checkCommitMetadata({ commits, core }) {
```
make more sense?

Either is more consistent with `checkCommitMessages`
