From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Fri, 26 Jun 2026 09:53:21 +0000
Message-ID: <534652.rc3480574617@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3480574617
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,126 @@
> [...]
> +    )
> +  } catch (e) {
> +    // Don't fail the whole bot run over a single PR (e.g. already a draft).
> +    return log(
> +      'stale-conflict',
> +      `convert to draft failed: ${e.message ?? e}`,
> +      true,
> +    )

Should this raise a `core.error` or `core.warning` to improve visibility on workflow runs?
