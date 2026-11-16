From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Mon, 16 Nov 2026 08:50:05 +0000
Message-ID: <587973.c6911761805@nixpkgs.nixlore.dev>
In-Reply-To: <587973@nixpkgs.nixlore.dev>
References: <587973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973#issuecomment-6911761805
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. `bun pm fetch` + `bun install --offline` would change *when* the prebuilts are downloaded, not *which*: `--os` still decides that at install time, and the size of the `node_modules` output — which is what puts this fixed-output derivation over Hydra's limit — stays the same either way.

That rewrite is a separate change to the same derivation, so please open it as its own PR instead of rewriting this one. This PR only narrows `--os` to the host OS, and it has just been rebased onto 2.3.0.
