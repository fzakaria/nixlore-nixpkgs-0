From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Fri, 21 Aug 2026 22:29:58 +0000
Message-ID: <553786.rc3834120926@nixpkgs.nixlore.dev>
In-Reply-To: <553786.rc3831742036@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.rc3831742036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3834120926
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch-policy.ts b/ci/github-script/check-target-branch-policy.ts
> @@ -0,0 +1,103 @@
> [...]
> +  | 'skip-development-merge'
> +  | 'dismiss'
> +
> +type TargetBranchPolicyResult = {
> +  decision: TargetBranchReviewDecision
> +  isExemptKernelUpdate: boolean
> +  isExemptHomeAssistantUpdate: boolean
> +}

I don't think `reasons` is a good name here: those exempt flags were raised, but it doesn't mean they were actual REASONS for the `decision`. (e.g. `isExemptHomeAssistantUpdate` may be `true` while the `decision` is still `nixos-rebuild` because the flag wasn't even considered because of the decision logic). So I'll make it `details`, seems less loaded.
