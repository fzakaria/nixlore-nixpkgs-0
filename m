From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: fix build
Date: Thu, 26 Mar 2026 22:00:54 +0000
Message-ID: <501673.rc2997888914@nixpkgs.nixlore.dev>
In-Reply-To: <501673.patch.1d1cc185e0d3@nixpkgs.nixlore.dev>
References: <501673@nixpkgs.nixlore.dev> <501673.patch.1d1cc185e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501673#discussion_r2997888914
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etelemetry/default.nix b/pkgs/development/python-modules/etelemetry/default.nix
> @@ -43,11 +40,19 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # RuntimeError: Connection to server could not be made
> +    # due to external network access
> +    "test_etrequest"
> +    "test_get_project"
> +    "test_check_available"

Interestingly, these tests currently [seem to pass on Hydra](https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.etelemetry.aarch64-darwin), even though they really shouldn't (?) as they do connect to the internet. I would've expected them to be skipped via [`no_cxn`](https://github.com/sensein/etelemetry-client/blob/v0.3.1/etelemetry/tests/test_client.py#L20) like on linux, or _maybe_ fail if `check_cxn` is somehow broken, but not pass. Weird.

In any case, it's probably a good idea to disable them for darwin, as they have failed regularly in the past on Hydra.
