From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 08:40:45 +0000
Message-ID: <451168.rc2423410130@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423202963@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423202963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423410130
X-GitHub-Login: wolfgangwalther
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

Using `gh pr merge` would move those requests outside the bottleneck rate-limiter. So I'd probably only try that, if the merge doesn't happen as part of the scheduled run anymore.
