From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 16:55:32 +0000
Message-ID: <440251.c3286071931@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#issuecomment-3286071931
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this will have to be merged to staging because of the rebuild count. Should I go ahead and switch the base branch now or is it better to hold off until we have the code finalized?

When targeting staging, if I'm not depending on code currently in staging (which this PR doesn't) I rebase it like so:

```
git fetch --all
git rebase -i $(git merge-base upstream/master upstream/staging-next)
```

(Where `upstream` is `git remote add upstream https://github.com/NixOS/nixpkgs`)

That way if someone wants to use `nixpkgs-review` with a carefully crafted `-p` line, they don't need to rebuild the world: they can use `--checkout commit` option to target the PR's HEAD commit. Works pretty well.
