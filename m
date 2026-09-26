From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Sat, 26 Sep 2026 13:57:07 +0000
Message-ID: <534652.rc4111570729@nixpkgs.nixlore.dev>
In-Reply-To: <534652.rc3480574617@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.rc3480574617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r4111570729
X-GitHub-Login: qweered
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

Switched to core.error — annotation only, doesn't set the exit code, so the run won't go red. Matches withRateLimit.js.
