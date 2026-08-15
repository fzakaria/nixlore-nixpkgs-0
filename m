From: "ErenAri" <ErenAri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisbpf: init at 0.10.0-unstable-2026-08-12
Date: Sat, 15 Aug 2026 09:43:34 +0000
Message-ID: <551808.c5301650758@nixpkgs.nixlore.dev>
In-Reply-To: <551808@nixpkgs.nixlore.dev>
References: <551808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551808#issuecomment-5301650758
X-GitHub-Login: ErenAri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @GraysonTinker — all three addressed:

- **Version convention** — fixed to `0.9.0-unstable-2026-08-12` (previous release + date, not the next version). Updated the commit subject to match.
- **Dropped the line comment** near `platforms`.
- **Why an unstable pin instead of the latest stable (0.9.0)?** The build needs upstream's `-DVMLINUX_H=<path>` CMake option so it can use the checked-in `vmlinux.h` instead of generating one from `/sys/kernel/btf/vmlinux` at build time (which isn't available in the Nix sandbox — the build isn't hermetic without it). That option landed after v0.9.0 (it's in the pinned commit `d0fa001`, not in any tagged release yet), so a stable tag can't build hermetically today. I'll switch this to a normal stable release as soon as upstream cuts one that includes it.

Disclosure: I use Claude Code to assist with this packaging; I'm the accountable maintainer and have reviewed and verified these changes (nix parse + prior hermetic build check in a `nixos/nix` container).
