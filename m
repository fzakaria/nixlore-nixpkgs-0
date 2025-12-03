From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gita: 0.16.6.1 -> 0.16.8.2
Date: Wed, 03 Dec 2025 05:27:36 +0000
Message-ID: <467355.rc2583667123@nixpkgs.nixlore.dev>
In-Reply-To: <467355.rc2583519173@nixpkgs.nixlore.dev>
References: <467355@nixpkgs.nixlore.dev> <467355.rc2583519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467355#discussion_r2583667123
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gita/package.nix b/pkgs/by-name/gi/gita/package.nix
> @@ -1,42 +1,65 @@
> [...]
> +    python3Packages.pytestCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  enabledTestPaths = [
> +    "${src}/tests"
> +  ];
> +

If I make the suggested change, the test phase runs with zero tests.

This occurs because in the `preCheck` I move to a temporary directory called `gita` to align with test suite assumptions. The test runner then needs to be told where the tests are.
