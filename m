From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Sun, 18 Jan 2026 22:16:52 +0000
Message-ID: <480395.rc2702768471@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2702768471
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -312,7 +388,7 @@ jobs:
>                            .filter((attr) => attr.split('.').length > 1)
>                          if (attrs.length > 0) {
>                            core.setFailed(
> -                            `${version} on ${system} has changed outpaths!\nNote: Please make sure to update ci/pinned.json separately from changes to other packages.`,
> +                            `${version} on ${system} has changed outpaths!\nNote: This indicates that commit ${ciPinBumpCommit} (which modified ci/pinned.json) also contains other changes that affect package outputs. Please ensure ci/pinned.json is updated in a standalone commit.`,

This line was already long, but is now even longer.

Should we consider breaking into a multiline `+` concatenation or using the `[].join(" ")` pattern?

---


Actual wording LGTM. We could simplify "that affect" to "affecting" if preferred.
