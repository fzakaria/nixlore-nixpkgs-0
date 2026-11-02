From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages: update hugging-face ecosystem
Date: Mon, 02 Nov 2026 00:07:33 +0000
Message-ID: <568954.rc4437932850@nixpkgs.nixlore.dev>
In-Reply-To: <568954.patch.2086f0a0504c@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev> <568954.patch.2086f0a0504c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954#discussion_r4437932850
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kernels/default.nix b/pkgs/development/python-modules/kernels/default.nix
> @@ -2,46 +2,149 @@
> [...]
> +    pytestCheckHook
> +    torch
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  # test_cli_cache calls the `kernels` executable
> +  preCheck = ''
> +    export PATH="$out/bin:$PATH"

Use `addBinToPathHook`.
