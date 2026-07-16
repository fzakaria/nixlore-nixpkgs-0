From: "kstiehl" <kstiehl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra full disk: cosmic-term build and others were aborted on hydra because of full disk
Date: Thu, 16 Jul 2026 12:08:02 +0000
Message-ID: <542551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542551
X-GitHub-Login: kstiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Hydra build aborted (out of disk space): cosmic-term

**Build:** https://hydra.nixos.org/build/337373286
**Package:** `cosmic-term`
**Jobset:** release-26.05 (see build page for exact jobset)
**Status:** Aborted, "hydra ran out of disk space"

#### What happened

The build was aborted by Hydra due to a disk space issue on the builder, not due to an actual build failure. Other builds appear to be succeeding again, so the underlying disk issue looks resolved.

#### Why a restart would help

`cosmic-term` (and the other `cosmic-*` packages) is a large Rust compile. Because there is no successful cache entry for this revision, every user of `cosmic-desktop` currently has to rebuild the full COSMIC Rust stack locally, which takes a very long time. Restarting the aborted job would repopulate the binary cache and unblock downstream `cosmic-*` consumers.

I verified the derivation itself is fine by building it locally against the same revision.

#### Questions

1. Is it possible to restart an aborted Hydra build like this one, or does it have to wait for the next evaluation to pick it up naturally?
2. Is this the right place to ask? If not, where should reports like this go (Matrix, Discourse, a different repo)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542551
