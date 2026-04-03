From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Reapply "ci: update pinned"
Date: Fri, 03 Apr 2026 23:21:28 +0000
Message-ID: <506437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506437
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out why "Build / darwin: shell" failed on #505118 and the previous PRs. [It's because we run out of disk](https://github.com/NixOS/nixpkgs/actions/runs/23965563439/job/69904729532#step:3:1001) (well, tmpfs) on the latest pinned version on MacOS only. This is because the checkouts are larger now, and by default the checkout action allocates 50% of memory for the tmpfs, which is 3.5GiB on MacOS (and 4GiB on Linux).

But we can't just allocate 4GiB instead. That would be too simple, and so we get the error "Desired memsize 4294967296 too large - defaulting to 3758096384 bytes" if we do that. Instead, I just remove the code that creates a tmpfs on MacOS. Surprisingly, the speed is good enough, nowhere near the 10x slowdown mentioned in the comment.

The logging I added would have saved me a lot of trouble figuring this out.

I've tested this by using the test workflow and hardcoding the checkout ref (which was adaquate to allow me to reproduce failures before I figured this out). It works! https://github.com/NixOS/nixpkgs/actions/runs/23966574483/job/69907603364?pr=506437

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506437
base-commit: c565d7756cf94614b865e4b44f035eedbb8f6c0f
