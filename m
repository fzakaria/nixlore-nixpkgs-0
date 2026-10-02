From: "kyleGrealis" <kyleGrealis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf: init at 1.0.0-beta.18
Date: Fri, 02 Oct 2026 01:16:42 +0000
Message-ID: <569193.c5943765988@nixpkgs.nixlore.dev>
In-Reply-To: <569193@nixpkgs.nixlore.dev>
References: <569193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569193#issuecomment-5943765988
X-GitHub-Login: kyleGrealis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and verified on bare-metal hardware for both supported Linux architectures:

* `x86_64-linux` (Lenovo ThinkPad P16s): Clean build, binary verified (`--version`, `--help`), and `nix build .#cloudflare-cf.passthru.tests.functional` passed.
* `aarch64-linux` (Raspberry Pi 5): Clean build on bare metal (confirming your QEMU emulation test). Both binary and `passthru.tests.functional` passed cleanly (`workerd`, `sharp`, and `blake3-wasm` all verified).

Excellent packaging work with `fetchPnpmDeps` and the integration tests in `test.mjs`.

I have been tracking and packaging `cf` in a standalone flake and would be glad to help co-maintain this in nixpkgs:

```nix
maintainers = with lib.maintainers; [ connornelson kylegrealis ];
```

If you'd like to add me in this PR, here is my maintainer snippet for `maintainers/scripts/maintainers-list.nix`:

```nix
  kylegrealis = {
    email = "kyle@kylegrealis.com";
    github = "kyleGrealis";
    githubId = 84798289;
    name = "Kyle Grealis";
  };
```

The changes look solid.
