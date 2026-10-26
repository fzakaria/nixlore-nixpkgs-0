From: "brendanerofeev" <brendanerofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] cloudflared: 2026.10.1 -> 2026.10.3
Date: Mon, 26 Oct 2026 23:29:59 +0000
Message-ID: <579392.c6429801898@nixpkgs.nixlore.dev>
In-Reply-To: <579392@nixpkgs.nixlore.dev>
References: <579392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579392#issuecomment-6429801898
X-GitHub-Login: brendanerofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native aarch64-linux verification passed for exact PR head 39b30f3cbddfbc0b3dbe1e1e4923637730317b1b.

Tested on a clean disposable AWS t4g.large running NixOS 26.05, using Nix 2.34.8 (native ARM64, not emulation).

- Built cloudflared from source with the standard package checkPhase enabled; packaged Go tests passed, including quic and quic/v3.
- cloudflared.tests.version passed.
- cloudflared.tests.refuses-to-autoupdate passed.
- Built executable reports cloudflared version 2026.10.3 (built unknown).

Commands:
```sh
nix --extra-experimental-features "nix-command flakes" build github:NixOS/nixpkgs/39b30f3cbddfbc0b3dbe1e1e4923637730317b1b#cloudflared --no-link --print-out-paths -L --option max-jobs 1 --option cores 2
nix --extra-experimental-features "nix-command flakes" build github:NixOS/nixpkgs/39b30f3cbddfbc0b3dbe1e1e4923637730317b1b#cloudflared.tests.version github:NixOS/nixpkgs/39b30f3cbddfbc0b3dbe1e1e4923637730317b1b#cloudflared.tests.refuses-to-autoupdate --no-link --print-out-paths -L --option max-jobs 1 --option cores 2
```

Package output: /nix/store/x756a0fmy5vkcyhya1gniys0vyx1gvn6-cloudflared-2026.10.3

This was direct nix build, not nixpkgs-review. No authenticated/live tunnel integration test was performed. Temporary test infrastructure has been removed.

AI-assisted testing and report; results are from the actual build and test logs.
