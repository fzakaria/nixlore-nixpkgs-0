From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 14:01:22 +0000
Message-ID: <553786.rc3804761946@nixpkgs.nixlore.dev>
In-Reply-To: <553786.r4961886280@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.r4961886280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3804761946
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -92,6 +102,27 @@ jobs:
>                'pkgs/top-level/release-supported-systems.json',
>              ].includes(file))) core.setOutput('pr', true)
>  
> +  github-script-tests:

I'm on the fence whether `test.yml` is the right place for this to live. Historically, `test.yml` has been a workaround for testing changes to `pull_request_target` workflows on PRs that change them. If we consider it a "test workflows" workflow, then I guess it's somewhat reasonable to expand its scope to also include "test CI scripts".
