From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libcec: fix pythonSupport
Date: Mon, 19 Oct 2026 23:07:08 +0000
Message-ID: <573303.rc4319768821@nixpkgs.nixlore.dev>
In-Reply-To: <573303.rc4265559238@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev> <573303.rc4265559238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303#discussion_r4319768821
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

It would be late to refactor `pythonImportsCheck` for 26.11, but I'd still like to get this PR in as it is now, since it fixes the issue reported by @psmedianator.
