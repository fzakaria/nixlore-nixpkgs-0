From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: set maintainer labels from latest maintainer map
Date: Fri, 31 Oct 2025 23:05:59 +0000
Message-ID: <457243.rc2482902400@nixpkgs.nixlore.dev>
In-Reply-To: <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
References: <457243@nixpkgs.nixlore.dev> <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457243#discussion_r2482902400
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -177,21 +261,44 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +      try {
> +        packages = JSON.parse(
> +          await readFile(`${pull_number}/packages.json`, 'utf-8'),
> +        )
> +      } catch (e) {
> +        if (e.code !== 'ENOENT') throw e
> +        // TODO: Remove this fallback code once all old artifacts without packages.json
> +        // have expired. This should be the case in ~ February 2026.

Is that the only case where this fallback is relevant? I'm wondering if the "TODO: remove" is invalid because there may be other edge cases where we still need a fallback. 🤷
