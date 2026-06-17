From: "bkaney" <bkaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rh: init at 0.2.1
Date: Wed, 17 Jun 2026 21:12:35 +0000
Message-ID: <532525.c4735534235@nixpkgs.nixlore.dev>
In-Reply-To: <532525@nixpkgs.nixlore.dev>
References: <532525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525#issuecomment-4735534235
X-GitHub-Login: bkaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the release tag hashes and force-pushed.

The previous package accidentally used the Cargo vendor hash as the `fetchFromGitHub.hash`. I recomputed both values from the immutable `v0.2.1` tag archive:

- `fetchFromGitHub.hash = "sha256-XpAAkjPNtcirEIm772jth3vu9h9Rjr/zcZ83EvxylME="`
- `cargoHash = "sha256-8yR1nb6aJ9DrgN3DP/bSZjWTo5luskS/QgxNG35zIgM="`

Verified locally with:

`nix --extra-experimental-features nix-command --extra-experimental-features flakes build .#rh --no-link`

The amended package commit still has the required `Assisted-by: OpenAI Codex` trailer.
