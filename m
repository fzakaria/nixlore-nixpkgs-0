From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Thu, 16 Oct 2025 14:52:37 +0000
Message-ID: <429835.rc2436331431@nixpkgs.nixlore.dev>
In-Reply-To: <429835.rc2433589494@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev> <429835.rc2433589494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#discussion_r2436331431
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/garak/default.nix b/pkgs/development/python-modules/garak/default.nix
> @@ -0,0 +1,350 @@
> [...]
> +    "test_dart_hallucinated_package"
> +    "test_perl_known_package"
> +    "test_perl_hallucinated_package"
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

Any idea why `writableTmpDirAsHomeHook` isn't resulting in a valid `$HOME` dir?
It's in both `nativeInstallCheckInputs` and `nativeCheckInputs`

If the hook ran it should be `"$NIX_BUILD_TOP/.home"` & the python lib

https://github.com/NVIDIA/garak/blob/main/garak/_config.py#L20-L24

The python lib does fall back to "$HOME/.config" AFAIK
