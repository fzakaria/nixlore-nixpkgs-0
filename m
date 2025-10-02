From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.click: 8.1.8 -> 8.2.1
Date: Thu, 02 Oct 2025 16:04:31 +0000
Message-ID: <425929.rc2399325727@nixpkgs.nixlore.dev>
In-Reply-To: <425929.rc2211801593@nixpkgs.nixlore.dev>
References: <425929@nixpkgs.nixlore.dev> <425929.rc2211801593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425929#discussion_r2399325727
X-GitHub-Login: jficz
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

I think this is the issue: https://github.com/pallets/click/issues/2899
Not sure what to do with it, it seems to be a parallelization issue.
