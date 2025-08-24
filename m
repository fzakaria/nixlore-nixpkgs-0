From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Sun, 24 Aug 2025 18:08:41 +0000
Message-ID: <435929.rc2296756495@nixpkgs.nixlore.dev>
In-Reply-To: <435929.rc2296638041@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.rc2296638041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2296756495
X-GitHub-Login: wolfgangwalther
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

Yeah, so GitHub will complain when requesting permissions in the called workflow, when they were not given in the calling workflow. That will just lead to a start up error, where the workflow won't even start running.

It looks like this: https://github.com/NixOS/nixpkgs/actions/runs/17187479040

```

Invalid workflow file: .github/workflows/test.yml#L74
The workflow is not valid. .github/workflows/test.yml (Line: 74, Col: 3): Error calling workflow 'NixOS/nixpkgs/.github/workflows/merge-group.yml@5a137567929f60e719b0764d353e13f60580f3d6'. The nested job 'unlock' is requesting 'statuses: write', but is only allowed 'statuses: none'.
```
