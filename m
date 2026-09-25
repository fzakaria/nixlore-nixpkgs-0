From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rosec: mark wasm providers as broken
Date: Fri, 25 Sep 2026 11:22:21 +0000
Message-ID: <559492.c5831557085@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492#issuecomment-5831557085
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last version update for this package, rosec's provider loading changed substantially. Most notably providers loaded from a user-controlled folder have their binaries are signed with a private key, which is fundamentally incompatible with how Nix works. Even if I were to wrap the signed providers as a derivation, loading them from the Nix store would still fail because the search paths are hardcoded, and I would have to ship a config that skips signature verification.

While I work on upstream changes and hope they get merged, I think the honest thing is to mark the providers as broken. They can technically still be used by copying the built artifacts into `~/.local/share/rosec/providers` and instructing rosec to skip signature verification, but that is not the recommended way to use the package, and I'd rather mark the providers as "broken" than encourage that mode.
