From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows: build nixos manual on PRs targeting staging-nixos
Date: Fri, 17 Apr 2026 23:50:26 +0000
Message-ID: <509875.rc3103953849@nixpkgs.nixlore.dev>
In-Reply-To: <509875.patch.da6b84dbdc27@nixpkgs.nixlore.dev>
References: <509875@nixpkgs.nixlore.dev> <509875.patch.da6b84dbdc27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509875#discussion_r3103953849
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -85,7 +85,7 @@ jobs:
>        - name: Build NixOS manual
>          if: |
>            contains(matrix.builds, 'manual-nixos') && !cancelled() &&
> -          contains(fromJSON(inputs.baseBranch).type, 'primary')
> +          (contains(fromJSON(inputs.baseBranch).type, 'primary') || fromJSON(inputs.baseBranch).branch == 'staging-nixos')

Can we do

```suggestion
          (contains(fromJSON(inputs.baseBranch).type, 'primary') || startsWith(fromJSON(inputs.baseBranch).branch, 'staging-nixos'))
```

instead? There is no staging-nixos-25.11 now, but I don't want this to be silently wrong if it's added in the future.
