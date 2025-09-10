From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage-1: make "testing patched programs" build output more useful
Date: Wed, 10 Sep 2025 23:31:27 +0000
Message-ID: <441915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441915
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the commands executed during the "testing patched programs" phase of the extra-utils build don't produce any output whatsoever.  Therefore, if something goes wrong in that phase, the build log is uninformative.  Mitigate this by adding a `set -x` immediately after the "testing patched programs" message is printed, causing the shell to print an execution trace.  This way we'll at least know _which command_ failed.

I wrote this PR to help me troubleshoot issue #441269. It does not _fix_ that issue, but I believe it is a desirable change in its own right, regardless of the eventual outcome of that issue.  If this PR is accepted I would request that it also be merged to ~at least the 25.05 release branches.~ whichever release branches are still receiving bugfixes at the time it lands.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/441915
base-commit: 5deb415c637db7c8987e8a5cba20a51c5a216ea3
