From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: disable test broken with numpy 2.5
Date: Mon, 29 Jun 2026 21:19:12 +0000
Message-ID: <536736.rc3494766467@nixpkgs.nixlore.dev>
In-Reply-To: <536736.rc3494568852@nixpkgs.nixlore.dev>
References: <536736@nixpkgs.nixlore.dev> <536736.rc3494568852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536736#discussion_r3494766467
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -132,6 +132,10 @@ buildPythonPackage (finalAttrs: {
>      # --numprocesses.
>      # New test in jax 0.10.2 (tests/random_impl_test.py).
>      "test_random_bits"
> +
> +    # Jax uses deprecated numpy logic as an oracle. Fixed upstream in jax 0.11.0, can't be properly backported.
> +    # https://github.com/jax-ml/jax/commit/d219f03b589a1075f499148113aa9c647e1be0b9
> +    "testCross"

This PR is against staging-next, it is broken here
