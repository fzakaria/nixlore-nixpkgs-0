From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/check-target-branch-policy: add exemption for kernel config
Date: Sun, 11 Oct 2026 17:00:22 +0000
Message-ID: <572634.rc4242420254@nixpkgs.nixlore.dev>
In-Reply-To: <572634.patch.c611bb7bac25@nixpkgs.nixlore.dev>
References: <572634@nixpkgs.nixlore.dev> <572634.patch.c611bb7bac25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572634#discussion_r4242420254
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch-policy.ts b/ci/github-script/check-target-branch-policy.ts
> @@ -62,6 +62,12 @@ export function evaluateTargetBranchPolicy({
>      shouldCheckNixosRebuild,
>    } = getTargetBranchPolicy({ base, head })
>  
> +  // https://github.com/NixOS/nixpkgs/pull/571141#issuecomment-6031098750
> +  // kernel config should go to staging-nixos
> +  const isExemptKernelConfig =
> +    base === 'staging-nixos' &&

For stable:

```suggestion
    base.startsWith('staging-nixos') &&
```
