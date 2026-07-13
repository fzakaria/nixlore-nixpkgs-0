From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Mon, 13 Jul 2026 11:49:07 +0000
Message-ID: <539100.c4957613905@nixpkgs.nixlore.dev>
In-Reply-To: <539100@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#issuecomment-4957613905
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed `ec3dfbf2dea1` with the review fixes:

- removed the custom updater and restored `nix-update-script { }`;
- added a Swift 6+ build-time guard around `patch-package-swift-legacy`;
- restored the `swift-crypto` context links;
- patched the Linux build failure by replacing `Date.ISO8601Format()` with `ISO8601DateFormatter().string(from:)`.

Validation:

- `nix-instantiate --parse pkgs/by-name/ag/age-plugin-se/package.nix`
- `nix eval --raw -f . age-plugin-se.version`
- `nix-shell maintainers/scripts/update.nix --argstr package age-plugin-se --arg skip-prompt true`
- `nix build -L -f . age-plugin-se` on `aarch64-darwin`
- `git diff --check -- pkgs/by-name/ag/age-plugin-se/package.nix`

No Linux builders are configured locally (`nix config show builders` is empty), so Linux confirmation is left to ofborg/nixpkgs-review.

AI disclosure: prepared with assistance from OpenAI Codex (GPT-5).
