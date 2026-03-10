From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Tue, 10 Mar 2026 15:30:39 +0000
Message-ID: <479404.rc2912606086@nixpkgs.nixlore.dev>
In-Reply-To: <479404.rc2908183470@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.rc2908183470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2912606086
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    dkimpy
> +  ];
> +
> +  # The build sandbox breaks these file permission tests
> +  preCheck = ''
> +    substituteInPlace test/test_config.py \
> +      --replace-fail "def test_config_requiresafekeys" "def disabled_test_config_requiresafekeys"
> +  '';

I fiddled with this a bit, and using `pytestCheckHook` didn't work for me:

```
error: some outputs of '/nix/store/cknp77wp1y2frkhznp4frdwlm5mzmpa6-openarc-1.3.0.drv' are not valid, so checking is not possible
```

I wonder if since this is a C project using plain `mkDerivation` if there is some needed context that isn't there. I'm a bit out of my depth. If you have other pointers, I'm all ears.
