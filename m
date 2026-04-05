From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hyperpyyaml: fix compatibility with ruamel-yaml 0.19
Date: Sun, 05 Apr 2026 23:23:13 +0000
Message-ID: <507090.rc3037486029@nixpkgs.nixlore.dev>
In-Reply-To: <507090.rc3037480056@nixpkgs.nixlore.dev>
References: <507090@nixpkgs.nixlore.dev> <507090.rc3037480056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507090#discussion_r3037486029
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperpyyaml/default.nix b/pkgs/development/python-modules/hyperpyyaml/default.nix
> @@ -26,6 +26,19 @@ buildPythonPackage rec {
>      hash = "sha256-/7OrIR61zQYl2+RjiOOlaqUGWBieon5fe8sgmEvKowo=";
>    };
> 
> +  postPatch = ''
> +    # https://github.com/speechbrain/HyperPyYAML/pull/33
> +    substituteInPlace setup.py \
> +      --replace-fail "ruamel.yaml>=0.17.28,<0.19.0" "ruamel.yaml>=0.17.28"

i wanted to keep it under same comment for upstream PR, added pythonRelaxDeps with comment to PR
