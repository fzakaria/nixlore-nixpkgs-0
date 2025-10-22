From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 17:30:47 +0000
Message-ID: <450864.rc2452820680@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452820680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -0,0 +1,76 @@
> [...]
> +    - cron: '42 19 * * 1'
> +
> +  # Allows manual trigger
> +  workflow_dispatch:
> +
> +permissions: {}
> +
> +jobs:

Just noticed we're missing the default shell stuff:


```suggestion
defaults:
  run:
    shell: bash

jobs:
```

We added this to every "regular" workflow (aka not the parent workflows merge-group, test, pr), because whenever you run a regular shell script step, we'll need this to have `-eo pipefail` be set. See docs: https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#defaultsrunshell

While there is currently no pipe used, I think, the idea is to have this in every header so that *if* some of that is introduced, it will not fail to report an error when it should (we hit that case, ofc...).
