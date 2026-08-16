From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.1.2 -> 2.0.0
Date: Sun, 16 Aug 2026 14:33:45 +0000
Message-ID: <552802.r4946408994@nixpkgs.nixlore.dev>
In-Reply-To: <552802@nixpkgs.nixlore.dev>
References: <552802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552802#pullrequestreview-4946408994
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and ran it on x86_64-linux. Two things, neither blocking.

**Generated files are staged into `$out`, so they ship twice.** `postInstall` writes into `$out/share/{completions,man}` and then installs out of there, leaving the staging copies behind: 13 man pages in `share/man/` next to the real ones in `share/man/man1/`, plus 5 files in `share/completions/`, including the `.elv` and `.ps1` that nothing installs. Staging in `$TMPDIR` instead takes the output from 38 files to 20, with man, bash, fish and zsh all still installed.

**`env.NIX_LDFLAGS` looks unnecessary.** Dropping it, RUNPATH comes out byte-identical (`dbus-1.16.2-lib/lib:glibc:gcc-lib`) and the binary still runs under `env -i`; the ld wrapper already adds the rpath for `buildInputs`. The comment says pkg-config leaves no rpath, which isn't what I see here. Only tested x86_64-linux, so if it went in for Darwin it may be worth scoping there.

Checked and fine: builds and runs with `+notify`; `finalAttrs.src.tag` evaluates and `/releases/v2.0.0` resolves; the license matches upstream's `MIT OR Apache-2.0`; the `notify` gate matches the crate's default features; the `withTcp` warning fires for both `true` and `false` and leaves the drv unchanged; nixfmt clean. Didn't test the aarch64 `-mno-outline-atomics` override.
