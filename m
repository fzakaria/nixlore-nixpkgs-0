From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/parse.nix: Fail on warning
Date: Mon, 20 Apr 2026 20:13:45 +0000
Message-ID: <511836.c4283974975@nixpkgs.nixlore.dev>
In-Reply-To: <511836@nixpkgs.nixlore.dev>
References: <511836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511836#issuecomment-4283974975
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the status of these warnings in Nixpkgs now? We can't merge CI that's already failing. If this is blocked by treewide cleanup, then it should be a draft and (ideally) reference blocking issues/PRs.

The treewides have been performed and to the best of my knowledge Nixpkgs is currently clear of any warnings. You can verify it yourself with `nix-build ci --arg nixpkgs ./. -A parse.lix_latest` or with running `find . -type f -iname '*.nix' | xargs -P $(nproc) /nix/store/4x8cv5517sxqdbbx7jshbc4bdxampsx9-lix-2.95.1/bin/nix-instantiate --parse 2>&1 >/dev/null`. If you want to do a failure test to be sure the check works, simply introduce a backslash at a random position in a random (single-line) Nix string
