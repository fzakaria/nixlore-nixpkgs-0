From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet-hook: Update dotnetCheckPhase to support Microsoft.Testing.Platform
Date: Thu, 15 Oct 2026 04:34:44 +0000
Message-ID: <574244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574244
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reviewing an update to `ilspycmd` https://github.com/NixOS/nixpkgs/pull/566467, I was going to suggest enabling tests for the package since they exist upstream. Unfortunately, the `dotnetCheckPhase` has hardcoded flags that assume the tests are written for the legacy `VSTest` framework. Notably the `--logger` and `-maxcpucount` flags passed to `dotnet test`. These flags cause tests written with the `Microsoft.Testing.Platform` to fail with error code `-5` since they are not valid for the test runner. 

I propose we either add support for detecting/selecting the testing platform and passing the appropriate flags or at least make it possible to disable the flags for packages that need it. In my case, I hacked up a `sed` invocation to demonstrate this was the issue with the tests (https://github.com/NixOS/nixpkgs/pull/566467#discussion_r4278435502). If we do not want to address this in the immediate term, I think a note about the limitations of `dotnetCheckPhase` should be noted in the `dotnet.section.md` docs. If I have free time in the next few weeks I may make a PR against this issue if the community agrees on extending the hook.

Addendum:
See https://learn.microsoft.com/en-us/dotnet/core/testing/migrating-vstest-microsoft-testing-platform for help in migrating flags.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574244
