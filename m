From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script/prepare: init from actions/get-merge-commit
Date: Wed, 20 Aug 2025 12:15:55 +0000
Message-ID: <434541.rc2287982452@nixpkgs.nixlore.dev>
In-Reply-To: <434541.r3136309862@nixpkgs.nixlore.dev>
References: <434541@nixpkgs.nixlore.dev> <434541.r3136309862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434541#discussion_r2287982452
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -24,7 +24,7 @@ module.exports = async function ({ github, context, core, dry }) {
>  
>      async function extract({ sha, commit }) {
>        const noCherryPick = Array.from(
> -        commit.message.matchAll(/^Not-cherry-picked-because: (.*)$/g)
> +        commit.message.matchAll(/^Not-cherry-picked-because: (.*)$/g),

Re `ci/github-script: run prettier`

I assume prettier is already part of our treefmt config? _EDIT: [seems it's not](https://github.com/NixOS/nixpkgs/blob/3839f96a13ff1b44e688f337327b3d28e75a94da/ci/default.nix#L22)._

If so, why is the diff affecting `commits.js` and `labels.js`, which are otherwise untouched by this PR?

If not, perhaps now is a good time to add it to our treefmt config, even if it only `includes` files in the `ci/` subtree for now?
