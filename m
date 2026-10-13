From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Tue, 13 Oct 2026 12:51:35 +0000
Message-ID: <570621.rc4258840795@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4258331752@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4258331752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4258840795
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix

IIUC, all we really need is:
1. A `disabled` arg is coerced to `meta.problems.unsupportedPython`.
2. The final `passthru.disabled` reflects whether `meta.problems.unsupportedPython` is set.[^1]
3. Passing `disabled` to `overridePythonAttrs` raises `buildPythonPackage-internal-disabled-overridePythonAttrs`.

Maybe I'm missing something, but I don't see why these need to be mutually exclusive. **1** and **2** can be done unconditionally on all code-paths, while **3** can be implemented separately by checking `newArgs ? disabled`[^2] in `overrideWith`?

[^1]: Reading `passthru.disabled` could produce an eval warning, too.
[^2]: Oversimplified: the actual impl would need to account for fixpoint-args, of course.
