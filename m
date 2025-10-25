From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/buffybox: 3.3.0 -> 3.4.2-unstable-2025-10-25
Date: Sat, 25 Oct 2025 22:34:35 +0000
Message-ID: <455593.r3380338699@nixpkgs.nixlore.dev>
In-Reply-To: <455593@nixpkgs.nixlore.dev>
References: <455593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455593#pullrequestreview-3380338699
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

i made some minor changes to the PR:
- `version = "3.4.2-unstable-2025-10-25"` instead of `"3.4.2-master-2025-10-25"`, to match nixpkgs conventions.
- updated the buffyboard module:
  - no `before = [ "getty.target"]`, as that conflicts with [new upstream defaults](https://gitlab.postmarketos.org/postmarketOS/buffybox/-/commit/c4b3729047b0539bfd40b1d3b44433186bea9a6a#e6ad8f6e4aa59d85a662c0a398b61c8aeab39046_3_3).
  - added `options.quirks.ignore_unused_terminals`, documented [here](https://gitlab.postmarketos.org/postmarketOS/buffybox/-/commit/c4b3729047b0539bfd40b1d3b44433186bea9a6a#0a27ba95ddedf861907affb1bb138a0a158f5dbc_48_48).
  
with these changes, the new buffyboard is working well on my Pinephone, touchscreen laptop and desktop 👍

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
