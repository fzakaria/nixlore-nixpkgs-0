From: "an1nf" <an1nf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Thu, 30 Jul 2026 23:09:27 +0000
Message-ID: <546761.rc3686869189@nixpkgs.nixlore.dev>
In-Reply-To: <546761.rc3686815169@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev> <546761.rc3686815169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#discussion_r3686869189
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-pkg-resources/default.nix b/pkgs/development/python-modules/standard-pkg-resources/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    build
> +    jaraco-envs
> +    jaraco-path
> +    jaraco-test
> +    coverage

Build fails. pytest.ini filters coverage.exceptions.CoverageWarning directly, separate from the pytest-cov plugin. colcon-coveragepy-result uses the same pattern, keeping it
