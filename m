From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/teams: restrict to NixOS org
Date: Mon, 10 Nov 2025 20:30:58 +0000
Message-ID: <460458.rc2511887461@nixpkgs.nixlore.dev>
In-Reply-To: <460458.rc2511842396@nixpkgs.nixlore.dev>
References: <460458@nixpkgs.nixlore.dev> <460458.rc2511842396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460458#discussion_r2511887461
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/teams.yml b/.github/workflows/teams.yml
> @@ -14,6 +14,7 @@ defaults:
>  
>  jobs:
>    sync:
> +    if: github.repository_owner == 'NixOS'

> Regarding the manual trigger: I think this should be added on-demand by forks

The manual trigger is already there - it's the `workflow_dispatch:` line further up. If that doesn't work in forks, this is terrible for debugging / development for those actions.

Adding stuff on-demand is really annoying, because you want to test *the commit that you are going to submit to Nixpkgs*, not one that you needed to modify.
