From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:07 +0000
Message-ID: <487045.rc2766015954@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.475e36b859c4@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.475e36b859c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015954
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/sources.json b/pkgs/by-name/mi/millennium/sources.json
> @@ -0,0 +1,98 @@
> [...]
> +        "repo": "curl",
> +        "rev": "curl-8_13_0",
> +        "hash" : "sha256-huAGWNm2rYBmgzUuYQ21IYp2skyQECelEkXPMBJY3cE="
> +    },
> +    "incbin-src" : {
> +        "owner": "graphitemaster",
> +        "repo": "incbin",
> +        "rev": "main",

Using 'main' as a revision value pins the build to a moving target rather than a specific commit or version tag. This violates reproducibility principles as the content at this branch name can change over time. Consider using a specific commit hash or version tag instead.
```suggestion
        "rev": "<pin-to-specific-commit-hash>",
```
