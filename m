From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 20:30:45 +0000
Message-ID: <525997.rc3376158260@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373903880@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373903880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376158260
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  ];
> +
> +  buildInputs = [ python ];
> +
> +  env.PYO3_PYTHON = python.interpreter;
> +
> +  buildPhase = ''
> +    runHook preBuild

 No action needed. buildPythonPackage unconditionally sets doCheck = false and doInstallCheck = true, and moves nativeCheckInputs into nativeInstallCheckInputs. So pytestCheckHook runs as part of installCheckPhase, after installPhase — prototext_codec_lib is already installed in site-packages when the tests execute. Confirmed by all tests passing in our build.
