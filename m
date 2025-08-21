From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 20:43:18 +0000
Message-ID: <435547.rc2292094373@nixpkgs.nixlore.dev>
In-Reply-To: <435547.rc2291794666@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.rc2291794666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2292094373
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -0,0 +1,70 @@
> [...]
> +    name: PR
> +    needs: [prepare]
> +    uses: ./.github/workflows/pr.yml
> +    # Those are not actually used on pull_request, but will throw an error if not set.
> +    permissions:
> +      issues: write
> +      pull-requests: write
> +      statuses: write

If explicitly asking for permissions we can't have doesn't lead to errors, then this is fine. Or at least, no worse than before.

I guess if this is already what we're doing in each of the individual workflows that had a `pull_request` trigger, then it _must_ be ok.

I assume the token will just get read access to the things it asked for write access on?
