From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Sun, 12 Oct 2025 17:23:33 +0000
Message-ID: <451362.rc2424636762@nixpkgs.nixlore.dev>
In-Reply-To: <451362.rc2424629416@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev> <451362.rc2424629416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#discussion_r2424636762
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

Well, it's not really wrong it's just that one of the 2x2 conditions will not happen, because r-ryantm / bots won't approve.

The problem with splitting: I haven't found a good way, yet, to make some of these "optional". Aka in this case, once I split this condition into two, then I need to start checking things more carefully, because one of these *can* fail and still be OK.
