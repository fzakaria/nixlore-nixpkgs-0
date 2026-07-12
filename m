From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: R (aarch64-darwin)
Date: Sun, 12 Jul 2026 03:14:15 +0000
Message-ID: <540935.c4949754513@nixpkgs.nixlore.dev>
In-Reply-To: <540935@nixpkgs.nixlore.dev>
References: <540935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540935#issuecomment-4949754513
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect log, I guess I'll have to descend into the staging-next PR...

```
git bisect start '--first-parent'
# status: waiting for both good and bad commits
# good: [999488783490e5a7bf0b4393f8ddbe7daf10edfe] python3Packages.inotifyrecursive: migration to pyproject (#539401)
git bisect good 999488783490e5a7bf0b4393f8ddbe7daf10edfe
# status: waiting for bad commit, 1 good commit known
# bad: [31220fd4944162ff520c72e25a2e2b897e6bdbb9] nodejs_24: fix riscv64-linux build (#539503)
git bisect bad 31220fd4944162ff520c72e25a2e2b897e6bdbb9
# good: [4d9855284390989750ef76785937143ec8e9092c] electron_38-bin,electron-chromedriver_38: drop (#539209)
git bisect good 4d9855284390989750ef76785937143ec8e9092c
# bad: [ab23c37a757b944d96e61fb9ea6812b26c8c3fae] mise: 2026.7.1 -> 2026.7.2 (#539624)
git bisect bad ab23c37a757b944d96e61fb9ea6812b26c8c3fae
# good: [6db40e19b108829d4d2602afbf288fec02f17e7a] linuxPackages.rtl8188eus-aircrack: switch to gglluukk's fork (#521901)
git bisect good 6db40e19b108829d4d2602afbf288fec02f17e7a
# bad: [8e47088096605b59e0d335853c6face614e67481] bruijn: 0-unstable-2026-05-03 -> 0-unstable-2026-07-05 (#539607)
git bisect bad 8e47088096605b59e0d335853c6face614e67481
# good: [49928bd4ad0aa8fb021c1ac71e8dc5921abf9783] cosmic-ext-applet-sysinfo: 0-unstable-2026-06-25 -> 0-unstable-2026-07-04 (#539446)
git bisect good 49928bd4ad0aa8fb021c1ac71e8dc5921abf9783
# bad: [1e94a0307f544377e2f2332daa7fca2833a1adc3] staging-next 2026-06-27 (#535855)
git bisect bad 1e94a0307f544377e2f2332daa7fca2833a1adc3
# first bad commit: [1e94a0307f544377e2f2332daa7fca2833a1adc3] staging-next 2026-06-27 (#535855)
```
