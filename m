From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libcec: fix pythonSupport
Date: Mon, 19 Oct 2026 22:56:23 +0000
Message-ID: <573303.rc4319701798@nixpkgs.nixlore.dev>
In-Reply-To: <573303.rc4265559238@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev> <573303.rc4265559238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303#discussion_r4319701798
X-GitHub-Login: SuperSandro2000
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

Hmm, probably, but that is probably a bigger change that will also break some things, so kinda late for 26.11
