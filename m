From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 23:10:15 +0000
Message-ID: <451168.rc2423202695@nixpkgs.nixlore.dev>
In-Reply-To: <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423202695
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -0,0 +1,249 @@
> [...]
> +      )
> +      return 'Enabled Auto Merge'
> +    } catch (e) {
> +      log('Auto Merge failed', e.response.errors[0].message)
> +    }
> +
> +    // Auto-merge doesn't work if the target branch has already run all CI, in which
> +    // case the PR must either be enqueued or merged explicitly.

Wow…

One problem with auto‐merge is that it will just spin there forever if e.g. eval fails. Not sure if that’s something we need to handle here, but it’s not great UX. I guess it’s the same for committers anyway…
