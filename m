From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Wed, 24 Jun 2026 10:26:18 +0000
Message-ID: <533376.c4788273277@nixpkgs.nixlore.dev>
In-Reply-To: <533376@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#issuecomment-4788273277
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon 

> Slightly concerned that the "test" CI [didn't run](https://github.com/NixOS/nixpkgs/actions/runs/28050423325?pr=533376), as there are definitely CI changes that need testing here. Have you tested the CI changes in a fork?

It didn't run because I didn't touch any of the [paths it triggers for](https://github.com/NixOS/nixpkgs/blob/ab5c3e293d465a831fd80770603f80ec0065e931/.github/workflows/test.yml#L57-L91), so it's not needed because the interface used by CI didn't change at all, which is `nix-build ci -A eval.singleSystem`, which I did test ;)

@llakala 

> Maybe things got broken in a later force push?

Can't reproduce. Running `nix-build ci -A eval.singleEval` doesn't give me any errors after adding such a removal problem. Only if `CuboCore.coregarage` is used elsewhere (I used `OVMF` to test, because it's also evaluated with `--arg quickTest true`), the error you see should occur.
