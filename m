From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Thu, 12 Nov 2026 00:05:29 +0000
Message-ID: <574536.r5866455046@nixpkgs.nixlore.dev>
In-Reply-To: <574536@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#pullrequestreview-5866455046
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay, I've been quite busy with GNOME stuff lately.

Had another look at this PR today and without having tested much, the diff looks mostly OK now imo.

> Which one sounds better?

It probably doesn't matter much, but since the NixOS test is one (or even the) reason we're trying to move command-not-found to a separate package, it probably makes sense to have everything reviewable and testable in one PR.

Just make sure you split your changes into commits of "logical units" of changes (i.e., avoid drive-by changes in commits) and make sure everything touched here evals on every commit in your PR.

---

Btw, potential nice side effect this PR could have: By moving command-not-found to a package, home-manager might be able to reuse that package. Looks like they currently [vendor their own version](https://github.com/nix-community/home-manager/blob/c77de65ece7f40307b901548042e294549278fd9/modules/programs/command-not-found/default.nix).
