From: "vinnyduke" <vinnyduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: go-mockery
Date: Mon, 12 Oct 2026 21:16:43 +0000
Message-ID: <572848.c6132755016@nixpkgs.nixlore.dev>
In-Reply-To: <572848@nixpkgs.nixlore.dev>
References: <572848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572848#issuecomment-6132755016
X-GitHub-Login: vinnyduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproduces on unstable tip `7fd4004` (2026-10-11), so the closure looks premature.

Repro: `nix build` sesh from that rev fails on the same derivation (`go-mockery-3.8.0`), same error in `checkPhase` (`task test.ci` → `mocks.generate`):

> could not import strings (… cannot decode "strings", export data version 5 is greater than maximum supported version 4)

i.e. mockery's vendored `x/tools` still can't read the new Go export data. Happy to retest on the next tip.
