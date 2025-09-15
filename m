From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdns-scanner: 0.22.4 -> 0.23.1
Date: Mon, 15 Sep 2025 16:46:22 +0000
Message-ID: <436735.r3225509510@nixpkgs.nixlore.dev>
In-Reply-To: <436735@nixpkgs.nixlore.dev>
References: <436735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436735#pullrequestreview-3225509510
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

>https://github.com/NixOS/nixpkgs/pull/436735#issuecomment-3220066389

Thanks for raising this concern. I did some testing on my NixOS machine with the upstream musl-linked 0.24.0 binary.

I can confirm that the Ctrl+C copy function does not work with default stty settings on Ghostty, Kitty, and Alacritty.
The only way I could get it to work was by first running `stty intr undef` in Alacritty.
Even with that change, it did not work on Ghostty or Kitty.

This might be because Ctrl+C is a common shortcut for copying in Windows terminals, whereas in Linux, Ctrl+Shift+C is the more widely used convention for this action.

This suggests the issue is likely not a Nix-specific build problem, but rather a behavioral inconsistency across different terminal emulators.
Assuming the Ctrl+C behavior is the only remaining concern, and the Nixpkgs build behaves similarly to the upstream musl binary, I think it would be okay to merge.

---

- NOTE: Upstream released new version [0.24.0](https://github.com/CramBL/mdns-scanner/releases/tag/v0.24.0)
- ref: https://github.com/CramBL/mdns-scanner/pull/157

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436735`
Commit: `cee6f1174a05e2d09e578a83a9ad89aa2fec017a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mdns-scanner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mdns-scanner

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- mdns-scanner

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- mdns-scanner

Reviewed-by: kachick <kachick@users.noreply.github.com>
