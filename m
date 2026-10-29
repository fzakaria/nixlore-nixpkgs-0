From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Thu, 29 Oct 2026 05:29:50 +0000
Message-ID: <458881.c6488821295@nixpkgs.nixlore.dev>
In-Reply-To: <458881@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#issuecomment-6488821295
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more thinking about this in the background, and usage with cargo-audit[able], I have come to a few conclusions:

1. This can never ever block builds, there's too many false positives
2. Should only be advisory.

Would be nice to use the cargo-auditable information we have. The best hopes I have for this are:
1. Informing package maintainers of things they should think about when updating a package
2. Give some data to scrape from Hydra logs for the security tracker

You can use this other tool I made recently to scan your systems today here https://github.com/RossSmyth/audit-nix-closure
Just be warned most of the advisories are not useful.

The new hook output
https://gist.github.com/RossSmyth/5c70aa29e1170d2f9a89ce266119dd95
