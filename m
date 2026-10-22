From: "joshzcold" <joshzcold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] riptide: init at 0.7.0
Date: Thu, 22 Oct 2026 18:04:38 +0000
Message-ID: <577470.c6347726958@nixpkgs.nixlore.dev>
In-Reply-To: <577470@nixpkgs.nixlore.dev>
References: <577470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577470#issuecomment-6347726958
X-GitHub-Login: joshzcold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `update.sh` as `passthru.updateScript`, so a riptide release that moves to a new CEF can be updated automatically too. It runs `nix-update` for the version and hashes, then reads the `cef` crate from the release's `Cargo.lock`. When CEF changed, it takes the new build's pins from https://cef-builds.spotifycdn.com/index.json, checks the tarball against the index's SHA-1, and writes the pins and hash into `package.nix`.

Tested with `maintainers/scripts/update.nix` from a rollback to 0.4.0 (CEF 154.0.33): one run reproduces this PR's `package.nix` exactly. On the current package it changes nothing. The package output is unchanged. I'll squash it into the init commit before merge if you prefer.
