From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: fix build in darwin sandbox
Date: Thu, 01 Oct 2026 01:31:25 +0000
Message-ID: <565882.r5373906559@nixpkgs.nixlore.dev>
In-Reply-To: <565882@nixpkgs.nixlore.dev>
References: <565882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565882#pullrequestreview-5373906559
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked the substitutions against the vendored libghostty-vt in 0.9.1: every `--replace-fail` pattern matches, both `/bin/ln` occurrences are covered, and each bare name resolves on PATH in the build (`xcrun` from xcbuild, `ranlib` from cctools, `cp`/`ln` from coreutils).

The remaining hardcoded paths are fine: `/bin/sh` is allowed by the Darwin sandbox, and the `/usr/bin/xcrun` in `MetallibStep.zig` is only reached via the GUI path, not the `-Demit-lib-vt` build herdr runs. Sandboxed aarch64-darwin build posted above confirms it. nixfmt is clean.

Assisted-by: Claude Code (Claude Fable 5.1), reviewed and verified by me.

Reviewed-by: agilesteel <agilesteel@users.noreply.github.com>
