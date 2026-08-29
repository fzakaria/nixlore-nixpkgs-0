From: "jamerrq" <jamerrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stockfish: init at 5.2.0
Date: Sat, 29 Aug 2026 23:49:57 +0000
Message-ID: <434628.c5465586813@nixpkgs.nixlore.dev>
In-Reply-To: <434628@nixpkgs.nixlore.dev>
References: <434628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434628#issuecomment-5465586813
X-GitHub-Login: jamerrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current master and force-pushed as a single squashed init commit.

@erooke 

No patch is needed now and you were right that nothing needs network access.
Tests are now enabled. The PyPI sdist doesn't ship `tests/`, so `src` is now fetchFromGitHub. 157 tests pass against Stockfish 18. The two `remaining_time` tests are disabled: they search with a wall-clock budget (wtime/btime), so the move the engine settles on depends on builder speed.

py-stockfish/stockfish#17

Also added changelog. Note the callPackage needs inherit (pkgs) stockfish; since the engine and the Python module share an attribute name.
