From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 09:01:25 +0000
Message-ID: <451168.rc2423421587@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423201502@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423201502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423421587
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -0,0 +1,249 @@
> [...]
> +    ['committed', 'head_ref_force_pushed'].includes(event),
> +  ) ?? { sha: pull_request.head.sha }
> +  const latestSha = latestChange.sha ?? latestChange.commit_id
> +  log('latest sha', latestSha)
> +  // Hopefully this will never happen, but if it does we better error out to avoid merging
> +  // something that has already been changed in the meantime.
> +  if (latestSha !== pull_request.head.sha)
> +    throw new Error('Could not find latest push event.')

I removed the comment and the check for latest SHA. At the time I wrote this, I didn't remember that the merge methods already check the SHA, so this is a non-issue.
