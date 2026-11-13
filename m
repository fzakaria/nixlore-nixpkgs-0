From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencode
Date: Fri, 13 Nov 2026 06:23:38 +0000
Message-ID: <585600.c6845856133@nixpkgs.nixlore.dev>
In-Reply-To: <585600@nixpkgs.nixlore.dev>
References: <585600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585600#issuecomment-6845856133
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming this on `x86_64-linux` with numbers, and pointing at a one-line cause.

**The size.** `opencode-node_modules-2.2.6` has a narSize of **4,460,220,024 B (4.15 GiB)**, so it is over Hydra's ~4 GiB output limit. Breakdown of `node_modules/.bun` (4.14 GiB of it):

| what | size |
| --- | --- |
| no platform suffix (real deps) | 1.53 GiB |
| `linux-*` (x64/arm64/ia32/ppc64/s390x/…) | 1.31 GiB |
| `darwin-*` (x64/arm64) | 0.92 GiB |
| other OSes (win32/android/freebsd/openbsd/netbsd/sunos/aix) | 0.38 GiB |

The cause is `--os="*" --cpu="*"` in the `node_modules` FOD: it installs the prebuilts of every platform, including the ~1.3 GiB that are not this host's. This is the same failure `@graham33` measured in #479617 (339 MiB at 1.1.14 → 4.0 GiB at 1.1.25) and that #483037 and #549498 pushed back under the limit twice; it has grown back over it at 2.2.5.

**This is not desktop-only.** `opencode` and `opencode-desktop` share one `node_modules` FOD (`opencode-desktop` inherits it from `opencode`), so both outputs are missing from the cache. On the current `nixos-unstable` the CLI job fails on exactly the derivation a user evaluates:

```
$ nix eval --raw nixpkgs#opencode.drvPath
/nix/store/2q0rlal948hn8pm4fpxh0371c60y5wlr-opencode-2.2.6.drv
$ curl -o /dev/null -w '%{http_code}\n' https://cache.nixos.org/hq40djvw61q55lzlardwfznzscjfbd22-opencode-2.2.6.narinfo
404
```

and Hydra's build 352872509 for `opencode.x86_64-linux` has that same drvpath and the status `Output limit exceeded` on `opencode-node_modules-2.2.6`. `opencode-desktop` (352894770) has it too, just propagated.

**Claimed fix.** Narrow `--os` to the host OS and keep `--cpu="*"`, so the output stays byte-identical across architectures of one OS and the existing per-OS `outputHash` still covers all of them (no third hash like #582675 needed):

```nix
--os=${if !stdenv.buildPlatform.canExecute stdenv.hostPlatform then "*" else if stdenv.hostPlatform.isDarwin then "darwin" else "linux"}
```

Measured on `x86_64-linux` at master (`e13bc98ca`): the FOD drops to narSize **2,695,257,416 B (2.51 GiB)**, i.e. 1.65 GiB under the old one and comfortably under the limit; both `opencode` and `opencode-desktop` still build and `opencode --version` passes its version check. Nothing needs the other platforms' prebuilts: the CLI compiles for the host and `opencode-desktop` packages host-only (`npx electron-builder --dir`, `dist/mac-*` on Darwin). Cross builds keep `"*"`.

I can open a PR for it. The only piece I cannot produce is the Darwin `outputHash` (no macOS machine here) — happy to open it with `lib.fakeHash` on the Darwin branch and take the value from the aarch64-darwin build, or to leave Darwin as-is and let someone with a Mac do that half.

(Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was produced with pi 1.5.2, primary model `opencode-go/deepseek-v4.1-flash`. Every figure above was measured on the submitting machine with the commands quoted, and the submitter is accountable for them.)
