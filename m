From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libcec: fix pythonSupport
Date: Wed, 14 Oct 2026 00:55:30 +0000
Message-ID: <573303.rc4265661453@nixpkgs.nixlore.dev>
In-Reply-To: <573303.rc4265559238@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev> <573303.rc4265559238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303#discussion_r4265661453
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycec/default.nix b/pkgs/development/python-modules/pycec/default.nix
> @@ -35,6 +37,15 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  passthru.tests.propagate-cec = runCommand "test-propagate-cec" { } ''
> +    ${writers.writePython3 "test-propagate-cec.py" {
> +      libraries = [ finalAttrs.finalPackage ];
> +      doCheck = false;
> +    } "import cec"}
> +
> +    touch "$out"
> +  '';

Yes, the hook in `pythonImportsCheck` runs as part of the build. So it will have access to all outputs that are used for building (even when they aren't included in `$out/nix-support/propagated-build-inputs`).

Maybe the hook should be refactored to derive `$PYTHONPATH` from `"$out/nix-support/propagated-build-inputs` instead of using the ambient `$PYTHONPATH` env var? This works for now though.
