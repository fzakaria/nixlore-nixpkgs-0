From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script/prepare: init from actions/get-merge-commit
Date: Wed, 20 Aug 2025 12:33:37 +0000
Message-ID: <434541.rc2288023189@nixpkgs.nixlore.dev>
In-Reply-To: <434541.rc2287967221@nixpkgs.nixlore.dev>
References: <434541@nixpkgs.nixlore.dev> <434541.rc2287967221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434541#discussion_r2288023189
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/get-merge-commit/action.yml b/.github/actions/get-merge-commit/action.yml
> @@ -35,50 +35,11 @@ runs:
> [...]
> -
> -            console.log(`Checking the commits:\nmerged:${mergedSha}\ntarget:${targetSha}`)
> -            core.setOutput('mergedSha', mergedSha)
> -            core.setOutput('targetSha', targetSha)
> -            return
> -          }
> -          throw new Error("Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com.")
> +          require('./ci/github-script/prepare.js')({

Apparently not - the labels and commits jobs also work without.
