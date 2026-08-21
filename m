From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Fri, 21 Aug 2026 16:00:05 +0000
Message-ID: <553786.rc3831742036@nixpkgs.nixlore.dev>
In-Reply-To: <553786.patch.30a8636adf7e@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.patch.30a8636adf7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3831742036
X-GitHub-Login: MattSturgeon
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

Should we consider making this API more explicit with something like:

```suggestion
type TargetBranchPolicyResult = {
  decision: TargetBranchReviewDecision
  reasons: {
    isExemptKernelUpdate: boolean
    isExemptHomeAssistantUpdate: boolean
  }
}
```

(`reasons`, `context`, `details`, etc)?
