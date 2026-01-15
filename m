From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 15:58:23 +0000
Message-ID: <480395.rc2694976715@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2694976715
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -36,6 +36,8 @@ jobs:
>      runs-on: ubuntu-slim
>      outputs:
>        versions: ${{ steps.versions.outputs.versions }}
> +      pinnedCommit: ${{ steps.find-pinned-commit.outputs.pinnedCommit }}
> +      pinnedCommitShort: ${{ steps.find-pinned-commit.outputs.pinnedCommitShort }}

Maybe I'm nitpicking, but I'm not sure the name `pinnedCommit` properly conveys that this is the commit that _modified_ the ci/pinned file, rather than the commit nixpkgs is pinned to.

IDK if there _is_ a concise name that conveys this. Some ideas:

- `ciBumpCommit`
- `ciPinBumpCommit`
- `commitTouchingCiPins`
- `touchPinsSha`
- `pinsTouchedCommit`
- `commitModifiedPins`

I'm not really happy with _any_ of these, but maybe they'll spark some inspiration?
