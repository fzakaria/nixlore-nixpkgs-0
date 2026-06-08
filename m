From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 20:31:39 +0000
Message-ID: <525997.rc3376163918@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373903920@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373903920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376163918
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      --frozen
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    site="$out/lib/${python.libPrefix}/site-packages"
> +    mkdir -p "$site/prototext_codec_lib"

No action needed. buildPythonPackage unconditionally sets doCheck = false and doInstallCheck = true, and moves nativeCheckInputs into nativeInstallCheckInputs. So pytestCheckHook runs as part of installCheckPhase, after installPhase — prototext_codec_lib is already installed in site-packages when the tests execute. Confirmed by all tests passing in our build.
