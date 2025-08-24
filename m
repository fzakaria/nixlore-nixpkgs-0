From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] workflows/eval.misc: run tasks in parallel
Date: Sun, 24 Aug 2025 10:38:05 +0000
Message-ID: <436424.c3218007126@nixpkgs.nixlore.dev>
In-Reply-To: <436424@nixpkgs.nixlore.dev>
References: <436424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436424#issuecomment-3218007126
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-vet` failed with another `error: SQLite database '/build/tmp.xMyOkaiX5T/db/db.sqlite' is busy`. I have a feeling the "can't create symlink" error that I fixed in Nix itself was just a symptom of something else. Probably something in nixpkgs-vet. Does nixpkgs-vet maybe run multiple nix processes in parallel or so?

Anecdotally, I've noticed the nix-eval-jobs stage of buildbox-nix typically throws out a lot of similar looking sqlite errors, which I've always dismissed as a symptom of its parallel eval.
