From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Tue, 17 Feb 2026 21:37:16 +0000
Message-ID: <469865.c3917208532@nixpkgs.nixlore.dev>
In-Reply-To: <469865@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#issuecomment-3917208532
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/cx816cql8m09452nqsc8ba1d30c4rj5x-nixpkgs-tarball-26.05pre1234.abcdef.drv'...
error: Cannot build '/nix/store/cx816cql8m09452nqsc8ba1d30c4rj5x-nixpkgs-tarball-26.05pre1234.abcdef.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wk63487zk5xn6pm8v1hxlamzc7v5lqzs-nixpkgs-tarball-26.05pre1234.abcdef
       Last 25 log lines:
       > error:
       >        … while calling the 'toJSON' builtin
       >          at /nix/store/pplmhn2rigx1s5ql6kx2r1x97gq8k8a3-source/pkgs/top-level/packages-info.nix:54:1:
       >            53| in
       >            54| lib.strings.toJSON {
       >              | ^
       >            55|   version = "2";
       >
       >        … while evaluating attribute 'packages'
       >          at /nix/store/pplmhn2rigx1s5ql6kx2r1x97gq8k8a3-source/pkgs/top-level/packages-info.nix:56:3:
       >            55|   version = "2";
       >            56|   packages = lib.listToAttrs (generateInfo [ ] (lib.recurseIntoAttrs pkgs));
       >              |   ^
       >            57| }
       >
       >        … while evaluating package set attribute path 'devpi-server'
       >
       >        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
       >
       >        error: cannot coerce null to a string: null
       > build times:
       > user time for the shell             0m0.000s
       > system time for the shell           0m0.000s
       > user time for all child processes   0m0.000s
       > system time for all child processes 0m0.000s
       For full logs, run:
         nix log /nix/store/cx816cql8m09452nqsc8ba1d30c4rj5x-nixpkgs-tarball-26.05pre1234.abcdef.drv
nix-build-uncached: nix build failed: exit status 1

Error: Process completed with exit code 1.
```
This seems to be unrelated to my changes and the remaining failing checks only fail in the `finalAttrs` version @mana-byte
