From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 07:03:02 +0000
Message-ID: <451168.rc2423371721@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423202963@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423202963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423371721
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -0,0 +1,249 @@
> [...]
> +      )
> +      return `[Queued](${resp.enqueuePullRequest.mergeQueueEntry.mergeQueue.url}) for merge`
> +    } catch (e) {
> +      log('Enqueing failed', e.response.errors[0].message)
> +    }
> +
> +    // Enqueing doesn't work if there is no merge queue for the target branch, in
> +    // which case we merge directly.

Since we're in a github runner which always has `gh` installed and authenticated, can't we drop all our custom logic and simply run `gh pr merge` or `gh pr merge --auto`?
