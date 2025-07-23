From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pymatgen
Date: Wed, 23 Jul 2025 13:48:17 +0000
Message-ID: <427385.c3108663791@nixpkgs.nixlore.dev>
In-Reply-To: <427385@nixpkgs.nixlore.dev>
References: <427385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427385#issuecomment-3108663791
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libraries don't go in your system config.
Use development shells - see https://nix.dev/tutorials/first-steps/declarative-shell.

If you can reproduce the issue in a dev shell, then there's something to discuss.

The hydra log is unrelated, it's a failure in duckdb due to
```
tests/fast/api/test_query_progress.py:46: AssertionError
=========================== short test summary info ============================
FAILED tests/fast/api/test_query_progress.py::TestQueryProgress::test_query_progress - AssertionError: query finished too quick
= 1 failed, 1917 passed, 86 skipped, 7 deselected, 3 xfailed in 101.16s (0:01:41) =
```

So hydra cannot repro your error.
