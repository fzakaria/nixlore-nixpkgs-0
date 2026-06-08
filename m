From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 20:33:25 +0000
Message-ID: <525997.rc3376176480@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373904008@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373904008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376176480
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonProtobuf
> +  ];
> +
> +  enabledTestPaths = [ "prototext-pyo3/tests/" ];
> +
> +  pythonImportsCheck = [ "prototext_codec_lib" ];

No action needed. buildPythonPackage unconditionally sets doCheck = false and doInstallCheck = true, and moves nativeCheckInputs into nativeInstallCheckInputs. So pytestCheckHook runs as part of installCheckPhase, after installPhase — prototext_codec_lib is already installed in site-packages when the tests execute. Confirmed by all tests passing in our build.
