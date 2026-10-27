From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Tue, 27 Oct 2026 08:49:18 +0000
Message-ID: <498572.c6437543008@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-6437543008
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compared the branch with today's master. Two blockers are mechanical, one needs a maintainer decision.

**Version gap.** The branch ships helium 0.19.2, which targets Chromium 155.0.8059.39; master is on 156.0.8078.47, so helium's patches are applied to a Chromium they weren't cut against. helium 0.20.1 targets 156.0.8078.47 exactly, and helium-linux 0.20.1.1 is out. Bumping both should clear the patch failures. That window closes when master moves to 157.

**Rebase.** Merging onto master conflicts only in `chromium/info.json`. Don't resolve it by hand: take master's copy and run `node pkgs/applications/networking/browsers/chromium/update.mjs --helium`. The script skips attributes you don't pass, so chromium and ungoogled keep master's pins.

**vet.** The 13 Oct run fails NPV-162/164/166, and this needs your call, @HeitorAugustoLN. Moving `helium` into `pkgs/by-name` hits NPV-123, since a by-name file can't reference paths outside its directory; `{ chromium, ... }: chromium.override { variant = "helium"; }` avoids that. The other half is `strictDeps` and `__structuredAttrs`, which chromium doesn't set. Enabling both on chromium invalidates chromium and ungoogled too; enabling them only for `variant == "helium"` is narrower, but then the helium build has to prove it works with them.

**Builds.** My review worker is 2 cores with a 60 minute limit, so I can't build this. @crackticker, @gvolpe, @lveneris: if one of you can build a rebased 0.20.1 branch and push it to the existing cache, testing is unblocked.

One more thing while `update.mjs` is open: fail the bump when helium's `chromium_version.txt` doesn't match nixpkgs' Chromium version. That mismatch caused this round and will recur on every bump.

I can prepare the rebased and bumped branch and open a PR against `helium/init` if that helps.

Disclosure: I drafted this with an AI assistant and reviewed it before posting.
