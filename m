From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: checkPhase impossible without buildPhase
Date: Sun, 15 Nov 2026 15:41:27 +0000
Message-ID: <588638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588638
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`buildPhase`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L321-L334) loads the `getGoDirs` function required in [`checkPhase`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L378-L380).

This means that a `dontBuild = true;` that still has a `doCheck = true;` will fail to run the tests.

What's more this actually silently successfully passes the `checkPhase` because there's no `-e` on the `checkPhase` so `for pkg in $(getGoDirs test); do` is skipped and the `checkPhase` exits.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588638
