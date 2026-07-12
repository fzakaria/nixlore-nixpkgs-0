From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbstck-dl: init at 0.10.1
Date: Sun, 12 Jul 2026 17:22:47 +0000
Message-ID: <541048.rc3566761602@nixpkgs.nixlore.dev>
In-Reply-To: <541048.rc3566686680@nixpkgs.nixlore.dev>
References: <541048@nixpkgs.nixlore.dev> <541048.rc3566686680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541048#discussion_r3566761602
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbstck-dl/package.nix b/pkgs/by-name/sb/sbstck-dl/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-mwjPFn0n/YmFLKyiyECnVuKJrT7hCzXVat48f99yCNE=";
> +  };
> +
> +  vendorHash = "sha256-eNcINIRo/g0LFoEkh1KBob/rQSdkTsSonUogHXwD770=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

While this still seems to be a question of taste, here's a snippet from the [official manual](https://nixos.org/manual/nixpkgs/stable/#var-passthru-tests-packages):

> It is also possible to use passthru.tests to test the version with [testVersion](https://nixos.org/manual/nixpkgs/stable/#tester-testVersion), but since that is a pretty trivial and recommended thing to do, we recommend using [versionCheckHook](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) for that, which has the following advantages over passthru.tests:
> - If the versionCheckPhase (the phase defined by [versionCheckHook](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook)) fails, it triggers a failure which can’t be ignored if you use the package, or if you find out about it in a [nixpkgs-review](https://github.com/Mic92/nixpkgs-review) report.
> - Sometimes packages become silently broken - meaning they fail to launch but their build passes because they don’t perform any tests in the checkPhase. If you use this tool infrequently, such a silent breakage may rot in your system / profile configuration, and you will not notice the failure until you will want to use this package. Testing such basic functionality ensures you have to deal with the failure when you update your system / profile.
> - When you open a PR, [ofborg](https://github.com/NixOS/ofborg)’s CI will run passthru.tests of [packages that are directly changed by your PR (according to your commits’ messages)](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building), but if you’d want to use the [@ofborg build](https://github.com/NixOS/ofborg?tab=readme-ov-file#build) command for dependent packages, you won’t have to specify in addition the .tests attribute of the packages you want to build, and nobody will be able to avoid these tests.

The compile-time overhead is also quite negligible for the benefit it provides.
