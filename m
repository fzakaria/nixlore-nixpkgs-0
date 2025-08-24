From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Sun, 24 Aug 2025 12:16:50 +0000
Message-ID: <435929.rc2296638041@nixpkgs.nixlore.dev>
In-Reply-To: <435929.patch.2c25cb0891d2@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.patch.2c25cb0891d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2296638041
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -76,6 +76,9 @@ jobs:
>      name: Merge Group
>      needs: [prepare]
>      uses: ./.github/workflows/merge-group.yml
> +    # Those are not actually used on merge_group, but will throw an error if not set.
> +    permissions:
> +      statuses: write

To satisfy my curiosity, does it matter whether `permissions` are set in the calling or called workflow?

I.e. if a called workflow asked for a permission not present in the calling workflow/job, that will fail?
