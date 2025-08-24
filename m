From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Sun, 24 Aug 2025 17:48:44 +0000
Message-ID: <435929.rc2296750940@nixpkgs.nixlore.dev>
In-Reply-To: <435929.patch.2c25cb0891d2@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.patch.2c25cb0891d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2296750940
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

I assume you meant "on `merge-group.yml`" rather then "on `merge_group`", but it'd probably be clearer to say:

```suggestion
    # Those are not actually used when testing, but will throw an error if not set.
```

Or:


```suggestion
    # Those are not actually used on pull_request, but will throw an error if not set.
```
