From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asynch: init at 0.4.0
Date: Tue, 01 Sep 2026 11:38:07 +0000
Message-ID: <558749.rc3903702247@nixpkgs.nixlore.dev>
In-Reply-To: <558749.patch.64f1825814e7@nixpkgs.nixlore.dev>
References: <558749@nixpkgs.nixlore.dev> <558749.patch.64f1825814e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558749#discussion_r3903702247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asynch/default.nix b/pkgs/development/python-modules/asynch/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ ruff ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    make check

We only want to run the pytest checks from https://github.com/long2ice/asynch/tree/dev/tests with pytestCheckHook. The linters are something upstream can take care of.
