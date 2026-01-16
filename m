From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove optional builtins prefixes from prelude functions
Date: Fri, 16 Jan 2026 18:43:48 +0000
Message-ID: <447403.c3761331001@nixpkgs.nixlore.dev>
In-Reply-To: <447403@nixpkgs.nixlore.dev>
References: <447403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447403#issuecomment-3761331001
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trueNAHO: Can you create a new PR for the release-25.11 branch, please? (I presume since it's auto-generated that it might be easier to do it that way than to cherry-pick and resolve conflicts.)

I opened https://github.com/NixOS/nixpkgs/pull/480781.

> > This needs to be backported or else other backports are going to be difficult.
>
> Good point. This applies equally to the other PRs in this series:
>
> 1. https://github.com/NixOS/nixpkgs/pull/447401
> 2. https://github.com/NixOS/nixpkgs/pull/447402
> 3. https://github.com/NixOS/nixpkgs/pull/447404
> 4. https://github.com/NixOS/nixpkgs/pull/444432
>
> We asked for the initial PRs to be split for easier review, however I'm fine to review a single backport.

Based on the following output, the other PRs were already merged prior to the `release-25.11` branch-off, meaning only this PR needs to be backported to `release-25.11`:
```bash
$ for commit in \
      b50da098117870e48cba6c110d290cb2a2dadf93 \
      44998896c6a811fcc4021e8ca75243b5d53e605b \
      6d1d15bb3610a98c8d6ba63e7e792cec53215227 \
      c078ee646535e63a08f709d3f1b5d122407e6f12 \
      d9335d5dd7057963bf0006432427e115b2825c4d
  do
      git merge-base --is-ancestor "$commit" release-25.11 || echo "$commit"
  done
c078ee646535e63a08f709d3f1b5d122407e6f12
```
> > Can you create a new PR for the release-25.11 branch, please? (I presume since it's auto-generated that it might be easier to do it that way than to cherry-pick and resolve conflicts.)
>
> If the backport is made of 5 commits (freshly generated, but still tagged with `(cherry picked from commit ...)`), then CI will be able to higlight the difference with the original commits from master, aiding review.

Are you referring to some general GitHub feature, or just https://github.com/NixOS/nixpkgs/pull/480781#pullrequestreview-3672235520? I usually run something like the following locally:
```fish
diff <(git show "$COMMIT_1") <(git show "$COMMIT_2")
```
