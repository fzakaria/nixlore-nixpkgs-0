From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Wed, 19 Aug 2026 14:37:32 +0000
Message-ID: <553786.rc3813960473@nixpkgs.nixlore.dev>
In-Reply-To: <553786.r4973046341@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.r4973046341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3813960473
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -85,7 +85,7 @@ jobs:
>          if: |
>            contains(matrix.builds, 'manual-nixos') && !cancelled() &&
>            (contains(fromJSON(inputs.baseBranch).type, 'primary')
> -            || startsWith(fromJSON(inputs.baseBranch).branch, 'staging-nixos')
> +            || contains(fromJSON(inputs.baseBranch).type, 'staging-nixos')

I don't fully understand why we're moving `'staging-nixos'` from the `branch` string to the `type` array.

As is, `'staging-nixos'` doesn't fit naturally alongside other types `'primary'`, `'secondary'`, `'channel'`.
