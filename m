From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 08:19:30 +0000
Message-ID: <451168.rc2423401057@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423202695@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423202695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423401057
X-GitHub-Login: wolfgangwalther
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

Yeah, I consider hanging auto-merge out of scope for here.
