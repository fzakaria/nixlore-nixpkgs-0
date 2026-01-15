From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 20:19:44 +0000
Message-ID: <480395.rc2695826620@nixpkgs.nixlore.dev>
In-Reply-To: <480395.rc2695609000@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.rc2695609000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2695826620
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -53,6 +55,57 @@ jobs:
> [...]
> +            ).filter((sha) => sha !== null)
> +
> +            if (commitsModifyingPinned.length === 0) {
> +              core.setFailed("Error: ci/pinned.json was not modified in this PR")
> +              return
> +            } else if (commitsModifyingPinned.length > 1) {
> +              core.setFailed(
> +                `Error: Multiple commits touch ci/pinned.json in this PR:\n${commitsModifyingPinned.join(

Yeah. I think usually the pr will only have one commit changing ci/pinned

I added this check to avoid having to add logic to pick the intended commit.
