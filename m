From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.blasthttp: init at 0.9.0, python3Packages.badsecrets: 0.13.47 -> 1.2.0
Date: Tue, 23 Jun 2026 08:29:53 +0000
Message-ID: <534422.rc3458185775@nixpkgs.nixlore.dev>
In-Reply-To: <534422.patch.6400c97afd0e@nixpkgs.nixlore.dev>
References: <534422@nixpkgs.nixlore.dev> <534422.patch.6400c97afd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534422#discussion_r3458185775
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blasthttp/default.nix b/pkgs/development/python-modules/blasthttp/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "blasthttp" ];
> +
> +  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "tests/python/test_ssl_verify.py"
> +    "tests/python/test_response_api.py"
> +    "tests/python/test_no_proxy.py"

From my experiment (add `__darwinAllowLocalNetwork = true;` on top of your previous commit) https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27999855676/job/82869718132

It seems you only need to disable
 
- tests/python/test_no_proxy.py::test_redirect_onto_proxied_host_reevaluates_no_proxy
- tests/python/test_no_proxy.py::test_redirect_onto_no_proxy_host_reevaluates_to_direct
