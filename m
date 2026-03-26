From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: fix build
Date: Thu, 26 Mar 2026 22:37:28 +0000
Message-ID: <501673.rc2998020080@nixpkgs.nixlore.dev>
In-Reply-To: <501673.rc2997888914@nixpkgs.nixlore.dev>
References: <501673@nixpkgs.nixlore.dev> <501673.rc2997888914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501673#discussion_r2998020080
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

Oh, this didn't require any change imo, tests are skipped correctly on linux on Hydra. Disabling for all platforms doesn't hurt though as they should be skipped anyway, but then I'd update the commit message to reflect that.
