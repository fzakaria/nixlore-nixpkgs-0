From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: don't add stale if issue was mentioned
Date: Mon, 15 Sep 2025 01:58:40 +0000
Message-ID: <443016.rc2347739584@nixpkgs.nixlore.dev>
In-Reply-To: <443016.patch.4c6b9993e642@nixpkgs.nixlore.dev>
References: <443016@nixpkgs.nixlore.dev> <443016.patch.4c6b9993e642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443016#discussion_r2347739584
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -263,6 +263,7 @@ module.exports = async ({ github, context, core, dry }) => {
>                'assigned',
>                'commented', // uses updated_at, because that could be > created_at
>                'committed', // uses committer.date
> +              'cross-referenced',

We could add `connected` ~~and `referenced`~~ here for the same reason?

(And both have `created_at`.)

EDIT: on further consideration, `referenced` might be too aggressive, as some random merges/pushes on a fork could trigger it.
