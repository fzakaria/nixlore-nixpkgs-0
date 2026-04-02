From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khard: fix build failure caused by sphinx
Date: Thu, 02 Apr 2026 20:05:19 +0000
Message-ID: <504616.c4180196409@nixpkgs.nixlore.dev>
In-Reply-To: <504616@nixpkgs.nixlore.dev>
References: <504616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504616#issuecomment-4180196409
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wrvsrx why did you vendor this patch and didn't sent it upstream? Upstream was aware of the failures with sphinx:

- https://github.com/lucc/khard/issues/352

And they just fixed it differently - by removing the typehints extension altogether [here](https://github.com/lucc/khard/commit/4e07412b8870f210409077a925d74ae47152a80c). Also, I just disabled `sphinxHook` in b851c0d7f0d7 (#502658) to fix the build of `khard`. At least 3 mistakes were done here:

- An (apparently somewhat popular) package was broken on branch `master` and you didn't check if it is still broken on branch `master` at the time you opened it.
- The maintainer @matthiasbeyer has approved this PR and asked [`@NixOS/nixpkgs-merge-bot`](https://github.com/orgs/NixOS/teams/nixpkgs-merge-bot) to merge this PR after the build was already fixed in https://github.com/NixOS/nixpkgs/pull/502658#issuecomment-4112744698 . This raises the worrying questions: 
  - Is @matthiasbeyer a true human who doesn't merge things automatically?
  - Can @matthiasbeyer be trusted for not abusing the nixpkgs-merge-bot for worse actions?
- You applied a fix to an upstream issue without consulting them first, although they clearly demonstrate they are active according to the upstream repository commit log and the PRs list. This mistake is expressed in 2 very apparent issues in the diff here:
  - The patch added is committed directly to Nixpkgs without any comment as to why isn't `fetchpatch` not used.
  - There is no comment above the patch at all.

Due to the above, I've opened:

- https://github.com/NixOS/nixpkgs/pull/506111
