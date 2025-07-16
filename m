From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.click: 8.1.8 -> 8.2.1
Date: Wed, 16 Jul 2025 23:17:39 +0000
Message-ID: <425929.rc2211801593@nixpkgs.nixlore.dev>
In-Reply-To: <425929@nixpkgs.nixlore.dev>
References: <425929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425929#discussion_r2211801593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -17,26 +17,60 @@
> [...]
> +  ];
>  
>    disabledTests = [
>      # test fails with filename normalization on zfs
>      "test_file_surrogates"
> +    # for some reason the tests fail to execute cat, even though they run with less just fine,
> +    # even adding coreutils to nativeCheckInputs explicitly does not change anything
> +    "test_echo_via_pager[test0-cat]"

```suggestion
    "test_echo_via_pager"
```
It's fine to disable all instances of test_echo_via_pager, even though I would really like to know what goes wrong here. Reading the code wasn't very enlightening to me.
