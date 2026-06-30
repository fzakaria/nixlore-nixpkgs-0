From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.21.3 -> 0.22.0
Date: Tue, 30 Jun 2026 11:59:21 +0000
Message-ID: <536969.c4843149456@nixpkgs.nixlore.dev>
In-Reply-To: <536969@nixpkgs.nixlore.dev>
References: <536969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536969#issuecomment-4843149456
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any opinions if the quoted part above is enough of a reason to include a line or two in the nixpkgs release notes?

I think not backporting this version to 26.05 and including it in the release notes for 26.11 is the right call.

Also, we could migrate [`nixosTests.gotosocial`](https://github.com/NixOS/nixpkgs/blob/76447518a6e337213da1d21bff42f320abe3e0f2/nixos/tests/web-apps/gotosocial.nix#L6) to use a [container test](https://github.com/NixOS/nixpkgs/pull/478109) instead of a full VM (`nodes.machine` -> `containers.machine`).

Edit: I just noticed we're shipping a binary called `gen` which seems to be the result of https://codeberg.org/superseriousbusiness/gotosocial/src/branch/main/internal/config/gen/gen.go used for some Go code generation, maybe we should remove that in postInstall?
