From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Wed, 19 Nov 2025 21:04:03 +0000
Message-ID: <461021.rc2543562210@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2543509328@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2543509328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2543562210
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    pytest-xdist
> +    pytestCheckHook
> +    requests-mock
> +    responses
> +    syrupy
> +    toml
> +  ];
> +

Investigated the test failures (in case we care):

- `tests/unit_tests/test_pytest_config.py::test_socket_disabled` is probably fine to disable
- `tests/unit_tests/indexes/test_indexing.py::test_incremental_fails_with_bad_source_ids` will need `langchain-core>=1.0.6` via https://github.com/langchain-ai/langchain/commit/e5e1d6c70521347e88ad0064b7cd58021fba09aa
