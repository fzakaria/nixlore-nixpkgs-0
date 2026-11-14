From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Sat, 14 Nov 2026 05:19:46 +0000
Message-ID: <587532.c6872302190@nixpkgs.nixlore.dev>
In-Reply-To: <587532@nixpkgs.nixlore.dev>
References: <587532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587532#issuecomment-6872302190
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both inline notes and the `installPhase` comment are addressed in 5d946d835.

- **Cross hash (line 100):** dropped the `"*"` branch instead of keeping the old hash for it. `--cpu="*"` already carries the target's prebuilts for any Linux target, `outputHash` throws for anything that is neither Linux nor Darwin, and `lib.systems.examples` has no darwin entry — so the branch could only ever be checked against the wrong hash. `pkgsCross.aarch64-multiplatform.opencode` now evaluates, and its `node_modules` build phase is byte-identical to the native one (`--os="linux"`, same `outputHash`), so the output path is the same store path.

- **Quoting (line 71):** `--os="${installOs}"`.

- **The `.exe` deletion is not a `--os=*` leftover.** `bun install --os=linux` still installs 14 Windows executables, because they are vendored in the tarballs rather than declared as win32 optional dependencies: `electron-winstaller/vendor/{7z-x64.exe,7z-arm64.exe,Setup.exe,signtool.exe,…}` and `@electron/windows-sign/vendor/signtool.exe`. Dropping the `find -delete` changes the FOD hash (`sha256-VaKq5czfTmBxF2KEyQ2XqcyR8vD7la+oDxAIKEczY48=` instead of `sha256-0CWB…`), so it stays, with the comment now saying where the files come from.

`nix-build . -A opencode` on x86_64-linux still succeeds with the same output path (`narSize` 2,695,257,416 B), and the PR description now says `fixes #585600` so the issue closes with the merge — thanks @delafthi.

(Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was produced with pi 1.5.2, primary model `opencode-go/deepseek-v4.1-flash`; the measurements above were run on the submitting machine.)
