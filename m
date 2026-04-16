From: "staslyakhov" <staslyakhov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec1,chipsec: archive chipsec1; chipsec 1.13.20 -> 2.0.2
Date: Thu, 16 Apr 2026 05:29:23 +0000
Message-ID: <510210.c4257586414@nixpkgs.nixlore.dev>
In-Reply-To: <510210@nixpkgs.nixlore.dev>
References: <510210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510210#issuecomment-4257586414
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors on darwin appear to be caused by a race-condition between chipsec and chipsec1 during package testing (I'm guessing due to the relaxed sandbox). I reran with `-j1` and that fixes it:

## `nixpkgs-review` result for [#510210](https://github.com/NixOS/nixpkgs/pull/510210)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510210 --build-arg="-j1"`
Commit: [`44028ac6443e0dfaf9b552520c359afe7f78102e`](https://github.com/NixOS/nixpkgs/commit/44028ac6443e0dfaf9b552520c359afe7f78102e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44028ac6443e0dfaf9b552520c359afe7f78102e..pull/510210/head))
Merge: [`5b98ea3e3beb42f7f0aa23219db09398b227dd3f`](https://github.com/NixOS/nixpkgs/commit/5b98ea3e3beb42f7f0aa23219db09398b227dd3f)

Logs: https://github.com/staslyakhov/nixpkgs-review-gha/actions/runs/24493455407

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- chipsec
- chipsec.dist
- chipsec1
- chipsec1.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- chipsec
- chipsec.dist
- chipsec1
- chipsec1.dist
