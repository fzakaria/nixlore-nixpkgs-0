From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Fri, 31 Oct 2025 22:12:28 +0000
Message-ID: <451362.rc2482795813@nixpkgs.nixlore.dev>
In-Reply-To: <451362.rc2424629416@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev> <451362.rc2424629416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#discussion_r2482795813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -47,9 +64,10 @@ async function runChecklist({ github, context, pull_request, maintainers }) {
>      'PR touches only files in `pkgs/by-name/`.': files.every(({ filename }) =>
>        filename.startsWith('pkgs/by-name/'),
>      ),
> -    'PR authored by r-ryantm or committer.':
> +    'PR authored or approved by r-ryantm or committer.':

I now added support for nested ORs, too. It looks like this:

---

Requirements to merge this PR:
- :white_check_mark: PR targets one of the allowed branches: master, staging, staging-next.
- :white_check_mark: PR touches only files in `pkgs/by-name/`.
- :white_check_mark: PR has maintainers eligible for merge.
- :white_check_mark: PR is at least one of:
  - :white_check_mark: Approved by committer.
  - :white_large_square: Authored by committer.
  - :white_check_mark: Authored by r-ryantm.
- :white_check_mark: wolfgangwalther can use the merge bot.
- :white_check_mark: wolfgangwalther is eligible to merge changes to the touched packages.

:heavy_check_mark: Merge completed
