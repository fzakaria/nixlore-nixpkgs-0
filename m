From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm_10_29_2: security issues < 10.33.4
Date: Fri, 26 Jun 2026 12:16:58 +0000
Message-ID: <535580.c4809489104@nixpkgs.nixlore.dev>
In-Reply-To: <535580@nixpkgs.nixlore.dev>
References: <535580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535580#issuecomment-4809489104
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pnpm_10_29_2` was initially created, because some (I think less than <10%) of packages relying on pnpm built, but crashed at runtime with pnpm 10.29.3 and later.

The root cause was the electron-builder NPM package relying on some pnpm behaviour that was kept until pnpm 10.29.2, see https://github.com/pnpm/pnpm/issues/10601.
It has been fixed in electron-builder 26.8.2 (https://github.com/electron-userland/electron-builder/pull/9618).

For package maintainers to migrate away from `pnpm_10_29_2` to `pnpm_10`, make sure that `pnpm-lock.yaml` contains electron-builder>=26.11.1 and test the binaries.

Affected paths:
- [x] pkgs/build-support/teleport/default.nix https://github.com/NixOS/nixpkgs/pull/536294
  - [x] backport https://github.com/NixOS/nixpkgs/pull/536323
- [ ] pkgs/by-name/ch/cherry-studio/package.nix
  - [ ] backport
- [x] pkgs/by-name/fe/feishin/package.nix https://github.com/NixOS/nixpkgs/pull/535716
  - [x] backport https://github.com/NixOS/nixpkgs/pull/535943
- [x] pkgs/by-name/fo/folo/package.nix https://github.com/NixOS/nixpkgs/pull/442838
  - [x] backport https://github.com/NixOS/nixpkgs/pull/536906
- [x] pkgs/by-name/gi/gitify/package.nix https://github.com/NixOS/nixpkgs/pull/537293
  - [x] backport https://github.com/NixOS/nixpkgs/pull/537537
- [x] pkgs/by-name/he/heroic-unwrapped/package.nix https://github.com/NixOS/nixpkgs/pull/536279
  - [x] backport https://github.com/NixOS/nixpkgs/pull/536322
- [x] pkgs/by-name/le/legcord/package.nix https://github.com/NixOS/nixpkgs/pull/536306
  - [x] backport https://github.com/NixOS/nixpkgs/pull/537204
- [x] pkgs/by-name/pe/pear-desktop/package.nix https://github.com/NixOS/nixpkgs/pull/535908
  - [x] backport https://github.com/NixOS/nixpkgs/pull/535913
- [x] pkgs/by-name/si/signal-desktop/package.nix https://github.com/NixOS/nixpkgs/pull/535818
  - [x] backport https://github.com/NixOS/nixpkgs/pull/536273
- [x] pkgs/by-name/sp/splayer/package.nix https://github.com/NixOS/nixpkgs/pull/536722
  - [x] backport https://github.com/NixOS/nixpkgs/pull/536808
- [x] pkgs/by-name/ve/vesktop/package.nix https://github.com/NixOS/nixpkgs/pull/536660
  - [x] backport https://github.com/NixOS/nixpkgs/pull/536729
- [x] pkgs/by-name/vi/vikunja-desktop/package.nix https://github.com/NixOS/nixpkgs/pull/537731
  - [x] backport https://github.com/NixOS/nixpkgs/pull/539665
- [x] pkgs/by-name/vi/vikunja/package.nix https://github.com/NixOS/nixpkgs/pull/536772
  - [x] backport https://github.com/NixOS/nixpkgs/pull/536781
- [x] pkgs/by-name/vo/voicevox/package.nix https://github.com/NixOS/nixpkgs/pull/536283
  - [x] backport https://github.com/NixOS/nixpkgs/pull/536330
- [x] pkgs/by-name/zu/zulip/package.nix https://github.com/NixOS/nixpkgs/pull/535504
  - [x] backport https://github.com/NixOS/nixpkgs/pull/536160
