From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: add trusted maintainers
Date: Sun, 02 Nov 2025 19:39:35 +0000
Message-ID: <457770.rc2484971907@nixpkgs.nixlore.dev>
In-Reply-To: <457770.patch.ebd21f3fb4c5@nixpkgs.nixlore.dev>
References: <457770@nixpkgs.nixlore.dev> <457770.patch.ebd21f3fb4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457770#discussion_r2484971907
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -37,13 +38,20 @@ function runChecklist({
> [...]
> +
>    const checklist = {
>      'PR targets a [development branch](https://github.com/NixOS/nixpkgs/blob/-/ci/README.md#branch-classification).':
>        classify(pull_request.base.ref).type.includes('development'),
>      'PR touches only packages in `pkgs/by-name/`.': allByName,
>      'PR is at least one of:': {
>        'Approved by a committer.': committers.intersection(approvals).size > 0,
> +      'Approved by a trusted maintainer.':

Similar to "development branches", I feel like "trusted maintainer" would benefit from linking to either the team's page or some docs describing what a "trusted maintainer" actually is.

Especially as this a new concept that almost everyone will be unfamiliar with.
