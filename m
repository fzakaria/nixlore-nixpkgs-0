From: "stevelr" <stevelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [Backport release-26.05] extra-container: 0.14 -> 0.17, new maintainer, new repo
Date: Fri, 16 Oct 2026 07:56:32 +0000
Message-ID: <574747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574747
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport of https://github.com/NixOS/nixpkgs/pull/573790

4/5 commits from that PR are included in the backport:

- **maintainers: add stevelr**
- **extra-container: add stevelr to maintainers, remove erikarvstedt**
- **extra-container: 0.14 -> 0.17, new repo**
- **nixos/programs/extra-container: add package option**

The release-notes commit was not included, because rl-2611 is not applicable to 26.05.

extra-container 0.14 is broken on 26.05, so this update is effectively a fix. Behavior changes vs 0.14:

- container assertions/warnings are now enforced at build time (previously silently ignored). configs with failing assertions will now error instead of producing a broken container.
- i686-linux dropped from supportedSystems

The new `package` option is additive; its default preserves prior behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574747
base-commit: 2c3354b5b4104fff2f3a386ed68fed3e9febd034
