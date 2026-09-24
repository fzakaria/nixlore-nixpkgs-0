From: "exceptionptr" <exceptionptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tsm-app: init at 1.1.16
Date: Thu, 24 Sep 2026 18:29:24 +0000
Message-ID: <566594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566594
X-GitHub-Login: exceptionptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unofficial Linux desktop client for TradeSkillMaster. It signs in to the TSM API, downloads auction house data, and writes the Lua files the TradeSkillMaster addon reads, for World of Warcraft running under Wine, Lutris, Proton or Steam.

- Upstream: https://github.com/exceptionptr/tsm-app-linux
- Release: https://github.com/exceptionptr/tsm-app-linux/releases/tag/v1.1.16
- Licence: MIT

### Notes for reviewers

**APScheduler 4 is vendored in a `let` binding.** The app uses the 4.x `AsyncScheduler` API and will not run on 3.x, and 4.x is still a pre-release, so `python3Packages.apscheduler` is not usable here. I am happy to split it out as `python3Packages.apscheduler_4` in a separate PR first if that is preferred; say the word and I will redo it that way.

**`wrapQtAppsHook` with `dontWrapQtApps`.** `buildPythonApplication` creates its own wrapper, so the Qt hook's arguments are folded into it via `preFixup` rather than letting the hook wrap separately. `qt6.qtbase` is in `buildInputs` because the hook reads the plugin prefix from it.

**`doCheck = false`.** The upstream test suite imports Qt widget modules, which need a display stack.

### Testing

I have not run `nixpkgs-review` on this. What I can say: upstream carries a flake whose package expression is the same in substance, and it builds and runs on x86_64-linux in upstream CI on every push, including a headless Qt self-test that constructs a `QApplication` through the wrapper. The differences here are `fetchFromGitHub` in place of the flake source and dependencies taken as arguments rather than from an overlay.

The source hash was taken with `nix-prefetch-url --unpack` against the v1.1.16 tarball.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566594
base-commit: d468b602d75c4ec511f6720de36adacf07019838
