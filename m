From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.python-lsp-ruff
Date: Thu, 06 Aug 2026 10:03:55 +0000
Message-ID: <548631.c5203175176@nixpkgs.nixlore.dev>
In-Reply-To: <548631@nixpkgs.nixlore.dev>
References: <548631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548631#issuecomment-5203175176
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ruff 0.16.0 removed](https://github.com/astral-sh/ruff/releases/tag/0.16.0) rule `E402` from its default rule set. But python-lsp-ruff 2.3.1 has two stale tests ([one](https://github.com/python-lsp/python-lsp-ruff/blob/00356b4e4f351422bf2e288df90d8c75699a1483/tests/test_ruff_lint.py#L294), [two](https://github.com/python-lsp/python-lsp-ruff/blob/00356b4e4f351422bf2e288df90d8c75699a1483/tests/test_ruff_lint.py#L240)) that still expect `E402` by default.

I've filed a PR upstream to fix the tests: https://github.com/python-lsp/python-lsp-ruff/pull/115

To workaround the problem in the meantime, one can disable just those two tests with:

```nix
(python-lsp-ruff.overridePythonAttrs (old: {
  # These two tests are temporarily broken upstream: https://github.com/NixOS/nixpkgs/issues/548631
  disabledTests = (old.disabledTests or []) ++ [
    "test_ruff_settings"
    "test_notebook_input"
  ];
}))
```
