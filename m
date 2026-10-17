From: "Kihara777" <Kihara777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-bilibili-stream: init at 2.1.5
Date: Sat, 17 Oct 2026 22:58:09 +0000
Message-ID: <574725.c6242689464@nixpkgs.nixlore.dev>
In-Reply-To: <574725@nixpkgs.nixlore.dev>
References: <574725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574725#issuecomment-6242689464
X-GitHub-Login: Kihara777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've split the four suggestions into two commits and pushed them:

- `ab2012c` — enable `__structuredAttrs` and use `lib.cmakeBool` for the CMake flags (suggestions 1 and 2)
- `c4d6b2a` — drop the comments that restated the code below them (suggestions 3 and 4)

Enabling `__structuredAttrs` changes how attributes reach the builder, so the store path moves relative to the initial commit. The produced files are unaffected: the two commits here produce the same output path as each other, and the `.so` is byte-for-byte the same as before, as are `config.json` and `en-US.ini`. Local `nixpkgs-review` runs on both commits report `1 package built`, with no failures.

Thanks again for the helpful review — it genuinely improved the package.

*(This comment was drafted with AI assistance and reviewed by me(> <)*
