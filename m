From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Sun, 12 Oct 2025 17:18:25 +0000
Message-ID: <451362.rc2424629416@nixpkgs.nixlore.dev>
In-Reply-To: <451362.patch.ffdc8205e5bf@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev> <451362.patch.ffdc8205e5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#discussion_r2424629416
X-GitHub-Login: emilazy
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

Considering https://github.com/NixOS/nixpkgs/pull/451324, let’s split this into “PR is automated” and “PR authored or approved by committer”, perhaps? The current description is just wrong, of course.
