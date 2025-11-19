From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Wed, 19 Nov 2025 20:41:03 +0000
Message-ID: <461021.rc2543509328@nixpkgs.nixlore.dev>
In-Reply-To: <461021.patch.6a4665cac71d@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.patch.6a4665cac71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2543509328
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

```suggestion

  enabledTestPaths = [
    # integration_tests require network access, database access and require `OPENAI_API_KEY`, etc.
    "tests/unit_tests"
  ];

```

We probably wanna carry this over from the original langchain. Explicitly enabling test paths also solves the pytest crash during collection. (langchain adds custom pytest options at runtime which don't get added when you don't explicitly specify `tests/unit_tests` as a test path.)
