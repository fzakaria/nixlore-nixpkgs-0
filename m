From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tkinter: fix build for python 3.10 and 3.11, enable tests
Date: Mon, 15 Sep 2025 17:14:35 +0000
Message-ID: <442184.rc2349635954@nixpkgs.nixlore.dev>
In-Reply-To: <442184.rc2349392405@nixpkgs.nixlore.dev>
References: <442184@nixpkgs.nixlore.dev> <442184.rc2349392405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442184#discussion_r2349635954
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
> @@ -64,24 +69,42 @@ buildPythonPackage {
> [...]
> +          [
> +            "test.test_tkinter"
> +            "test.test_ttk"
> +          ];
> +    in
> +    ''
> +      runHook preCheck
> +      python -m unittest ${lib.concatStringsSep " " testsNoGui}

`unittestCheckHook` unfortunately always runs `unittest discover` and I can't get it to select only the tests that we need. `${python.interpreter} -m unittest` might actually be cleaner here, as it allows us to explicitly define the tests we want to run. Happy to take any suggestions though if you know a better way!
