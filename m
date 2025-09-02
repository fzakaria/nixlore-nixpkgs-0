From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Tue, 02 Sep 2025 09:00:19 +0000
Message-ID: <436779.c3244440520@nixpkgs.nixlore.dev>
In-Reply-To: <436779@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#issuecomment-3244440520
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this good for review now, aside from those ugly hunks of hash changes (either due to eval error for hash type not present, or caught by rocq-community/coq-nix-toolbox CI), this PR

- add support for `hash`
- raise deprecation warning if `release.<version>.sha256` is used, or `builtins.fetchTarball` is used (rocq-community/coq-nix-toolbox CI uses this to build coq and rocq-core master without pining to a specific commit with hash. I found no usage of this in nixpkgs tree, the warning should also cause nixpkgs CI failure if it's accidentally used)
- add some inline documentation on meta-fetch helper
- some cleanup in `isString` and `isAttrs`
- as mentioned above, rocq packages will get `hash` support

after this is merged, i'll do a full sweep of in-tree rocq/coq packages, make sure nothing goes bad, and change `sha256` to `hash` (maybe also remove some of the unused but pinned versions? need discussion on this)
