From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 17 Aug 2026 23:24:01 +0000
Message-ID: <546306.rc3799508858@nixpkgs.nixlore.dev>
In-Reply-To: <546306.rc3798203900@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.rc3798203900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3799508858
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix

Applied, on `e2b` only. Thanks for running the review — I could not have caught this myself: nix on macOS defaults to `sandbox = false`, and `trusted-users` here is `root`, so `--option sandbox true` is ignored for me. Every "builds on aarch64-darwin" I reported was therefore unsandboxed, which is why the in-process frame server could bind freely.

`e2b-code-interpreter` does not need the flag — its failure in your run was purely cascading from `e2b`. Its only enabled test is `tests/test_sandbox_url.py`, which constructs `Sandbox`/`AsyncSandbox` objects and asserts on the resolved URLs without making a request (upstream even comments that constructing an instance makes no network requests).

While in there I also tightened `enabledTestPaths` from `tests/*.py` to `tests/test_*.py`. The old glob was handing `conftest.py` and `envd_frame_server.py` to pytest as if they were test files; same 256 tests either way, just a clean invocation.
