From: "igorvolocRC" <igorvolocRC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Tue, 28 Jul 2026 21:56:27 +0000
Message-ID: <546440.rc3669461880@nixpkgs.nixlore.dev>
In-Reply-To: <546440.rc3668166160@nixpkgs.nixlore.dev>
References: <546440@nixpkgs.nixlore.dev> <546440.rc3668166160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440#discussion_r3669461880
X-GitHub-Login: igorvolocRC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix


I investigated the signing behavior further. My environment is:

- macOS 27.0 beta, build `26A5388g`
- Darwin `27.0.0`, `arm64`
- Nix `2.34.8+1`
- Nixpkgs Bun `1.3.13`
- The package was also tested with `--option sandbox true`

OpenCode's build calls `Bun.build({ compile: ... })`, which produces an ad-hoc signed Mach-O executable, and then immediately executes it for the upstream smoke test. With the signing changes removed, that smoke test exited with status 137 on my system. A preserved unsigned output also fails:

```console
$ codesign --verify --strict --verbose=4 .opencode-wrapped
.opencode-wrapped: invalid signature (code or signature have been modified)
In architecture: arm64
```

The explicit signIfRequired repairs the generated executable before it is used for shell-completion generation. autoSignDarwinBinariesHook then ensures the final output remains valid after fixup and wrapping. The resulting package passes strict verification and reports version 1.18.7.

This appears related to a confirmed Bun issue:

- https://github.com/oven-sh/bun/issues/32159
- https://github.com/oven-sh/bun/pull/32162

Bun reproduced an incorrect final CodeDirectory page hash and stale signature bytes in bun build --compile output. The fix remains unmerged. I also tested official and Nix-packaged Bun 1.3.14; both still produced an executable rejected by codesign --verify --strict.

There is a separate Bun 1.3.14 Nix/Linux regression, which is why Nixpkgs still uses 1.3.13:

- https://github.com/oven-sh/bun/issues/31023
- https://github.com/oven-sh/bun/pull/31024
- https://github.com/NixOS/nixpkgs/pull/519796

I could not find an Apple statement confirming that macOS 27 generally introduced stricter Mach-O validation, and invalid Bun binaries have also been killed on older macOS versions. Therefore, I do not want to attribute the difference solely to macOS 27.

Could you share your macOS version/build and the output of codesign --verify --strict --verbose=4 for the unsigned generated binary? That could help determine whether the difference is caused by the OS build, artifact layout, or another execution-policy difference.
