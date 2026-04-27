From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.37.2 -> 1.40.8
Date: Mon, 27 Apr 2026 12:46:26 +0000
Message-ID: <513723.r4180990884@nixpkgs.nixlore.dev>
In-Reply-To: <513723@nixpkgs.nixlore.dev>
References: <513723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513723#pullrequestreview-4180990884
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @SampaioLeal thanks for opening a PR.

I think there may be a mistake here considering the vendorHash hasn't been changed but there have been `go.sum` changes across those versions.
https://github.com/stripe/stripe-cli/compare/v1.37.2...v1.40.8#diff-3295df7234525439d778f1b282d146a4f1ff6b415248aaac074e8042d9f42d63

For many packages they have the one hash to update for the src but since go has additional dependencies the `vendorHash` may also need changes.
If you rebuilt `stripe-cli` without first invalidating the `vendorHash` it will find the existing cached dependencies from last time and may continue to work.
To invalidate the hash I tend to replace a random character in the middle with `x` or (for most hashes in nixpkgs now) you can leave them empty `""` to fetch it fresh.

Tools like `nix-update` should also automatically update the extra hashes for well known ecosystems like go and rust.

---

After confirming:

https://github.com/user-attachments/assets/94bfa85d-9a36-4952-b1da-9fb6b7451f95
