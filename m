From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardamum: init at 1.0.0
Date: Tue, 08 Dec 2026 05:55:47 +0000
Message-ID: <593850.r6235059814@nixpkgs.nixlore.dev>
In-Reply-To: <593850@nixpkgs.nixlore.dev>
References: <593850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593850#pullrequestreview-6235059814
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine here per the nixpkgs-review run, thanks. A few things:

- Default features include `vendored`, which turns on `rusqlite/bundled`. So the default build compiles its own sqlite and `sqlite'` in `buildInputs` plus the `-rpath` do nothing. Your upstream package.nix guards this with `systemSqlite`. Can we port that, or build with system sqlite on purpose?
- `aws-lc` in `buildInputs` for `rustls-aws`: upstream doesn't have it and aws-lc-sys builds its own. Was this tested? If not, I'd drop it.
- The `windows.pthreads` sqlite override seems like it belongs in the sqlite derivation or in your upstream file, not here. himalaya doesn't carry it.
- Nit: the `__darwinAllowLocalNetworking` comment contradicts `--bins`. Which test needs it?
