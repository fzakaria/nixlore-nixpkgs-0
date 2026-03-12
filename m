From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Thu, 12 Mar 2026 07:22:38 +0000
Message-ID: <495531.rc2922769301@nixpkgs.nixlore.dev>
In-Reply-To: <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2922769301
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
> @@ -0,0 +1,109 @@
> [...]
> +
> +  return Promise.all(
> +    shas.map(async (sha) => {
> +      /* Format of the git output is:
> +          ```
> +          commit subject
> +
> +          \d+\t\d+\t[file path]

The comment describes --numstat format (\d+\t\d+\t[file path]) but the code uses
 --name-only which outputs just file paths
