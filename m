From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.7.1
Date: Thu, 03 Sep 2026 17:18:42 +0000
Message-ID: <554233.c5529428565@nixpkgs.nixlore.dev>
In-Reply-To: <554233@nixpkgs.nixlore.dev>
References: <554233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554233#issuecomment-5529428565
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest release of openlogi is already 0.8.3. However, it's not trivial to bump it directly to that version. The facts I found:

- Since 0.7.2,
  - `openlogi-gui` is renamed to `openlogi-desktop`.
  - One additional binary is released: `openlogi-overlay`. It is optional—not required for the CLI, agent, or desktop to function 100%.
  - openlogi ships its own `package.nix`. It's a flake package, not a nixpkgs package, so we can't copy it directly.
- Since 0.7.4, openlogi's minimum supported rust version (MSRV) increased to 1.98. As of today, nixpkgs's rust is 1.97 on `master` and `nixpkgs-unstable`. 1.98 is in `staging` only (relevant PRs: #554749, #556949). Bumping openlogi to 0.7.4+ doesn't work until rust 1.98 lands in `master`.

Given these, I think bumping to 0.7.3 is the best option. It settles the breaking change (the `-gui` to `-desktop` rename), so later bumping it to 0.8 would be smooth. It also doesn't depend on rust 1.98 landing in `master`.

@imcvampire if you agree bumping to 0.7.3, I would love to make the PR. Also we should decide whether to also build `openlogi-overlay`.
