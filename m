From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 22:33:13 +0000
Message-ID: <553786.rc3808539273@nixpkgs.nixlore.dev>
In-Reply-To: <553786.rc3804761946@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.rc3804761946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3808539273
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

#554075 is merged now. @booxter can you rebase on master, dropping your `test.yml` changes, and instead add a `run: node --test` step to the new `github-script` job in `check.yml`?

Below the typecheck step: https://github.com/NixOS/nixpkgs/blob/b2cf7e6c5b7715ce3bee6474762b67054eafa867/.github/workflows/check.yml#L162-L164
