From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dive: remove obsolete libpod dependencies
Date: Mon, 05 Oct 2026 02:19:35 +0000
Message-ID: <569646.r5409424229@nixpkgs.nixlore.dev>
In-Reply-To: <569646@nixpkgs.nixlore.dev>
References: <569646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569646#pullrequestreview-5409424229
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed and tested locally on x86_64-linux:

- Confirmed upstream 3fbc016 removed the embedded libpod integration, and v0.9.1's update (bbc144aa) kept the now-obsolete build inputs — the removal is justified.
- `nix build .#dive` succeeds; the derivation now only pulls in `go` and `install-shell-files` (no gpgme/btrfs-progs/lvm2/pkg-config).
- Functional test with `alpine:3.20`: `dive --ci --source podman` and `--source docker-archive` both analyze the image correctly and exit 0.

LGTM, nice cleanup.

Reviewed-by: ryan4yin <ryan4yin@users.noreply.github.com>
