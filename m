From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glaxnimate: 0.5.4 -> 0.5.80
Date: Wed, 17 Sep 2025 22:56:35 +0000
Message-ID: <443852.rc2356957949@nixpkgs.nixlore.dev>
In-Reply-To: <443852.rc2356682501@nixpkgs.nixlore.dev>
References: <443852@nixpkgs.nixlore.dev> <443852.rc2356682501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443852#discussion_r2356957949
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/glaxnimate/default.nix b/pkgs/kde/misc/glaxnimate/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +        python3Packages.lottie
> +      ]
> +    }"
> +  ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = glaxnimate;
> +    command = "${lib.getExe xvfb-run} glaxnimate --version";

It actually 100% can’t, I think: `versionCheckHook` can only handle one argument, which isn’t enough when you need `xvfb-run`. (This is copied from the old package, FWIW.)
