From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages: add tests for elm compiler and related tooling
Date: Wed, 11 Nov 2026 13:47:13 +0000
Message-ID: <586525.c6797538724@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525#issuecomment-6797538724
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I should've started by saying that my goal with this is to make it very easy to understand which stuff under `elmPackages` breaks with the upcoming 0.19.x and 1.0 releases.  (I'm already using it as I start to work on the 0.19.3 update.)

That's why I started by creating these tests at a point prior to the 0.19.2 update, so I could capture which utils were already broken and which were newly broken by 0.19.2.  So that's why I've preserved the merge commit etc.  But if we don't think it's useful, I can squash everything together and instead give more explanation in the squashed commit message.

> 90k loc seems to be a bit excesive for something like this. Did you really meant to commit generated code for elm-syntax etc? It doesn't look like something that belongs to the repository.

committing exactly these two files from `.../elm-stuff/generated-code/jfmengels/elm-review/...` is the only way I've found to make `elm-review`'s `prepare-offline` + `--offline` mode work inside a nix sandbox.  (It's a lot better than it used to be at least; see https://github.com/jerith666/elbum/commit/beda2838d4eb8bcb536bb8822cb8a2e6f4ab570d.)

Whether the benefit of being able to test `elm-review` is worth this trade-off ... well, I clearly think it is.  ;-)  But if not, we can take it out.  My only other idea is something hacky with a fixed-output derivation that just does `echo "elm-review worked" > $out` after running `elm-review` in a non-`--offline` mode ... haven't tried that to see if it'd actually work though.

> I'm not sure if this was AI assisted - if it was you should disclose this

See the initial description:

> Claude emitted lsp-test.py and I made minor modifications to it. It also emitted an early version of the elm-live background-job management code.

(I did `--amend` the commit message to include that too, sorry for that oversight!)
