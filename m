From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/teams: restrict to NixOS org
Date: Mon, 10 Nov 2025 20:13:22 +0000
Message-ID: <460458.rc2511842396@nixpkgs.nixlore.dev>
In-Reply-To: <460458.patch.694cb8ac102f@nixpkgs.nixlore.dev>
References: <460458@nixpkgs.nixlore.dev> <460458.patch.694cb8ac102f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460458#discussion_r2511842396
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

Good catch.

Since we also have a manual trigger which can be used for debugging in forks, we should do this:

```suggestion
    if: github.event_name != 'schedule' || github.repository_owner == 'NixOS'
```

This is the same as in the `bot.yml` workflow.
