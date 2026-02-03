From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3dtiles: init at 12.0.0
Date: Tue, 03 Feb 2026 08:03:22 +0000
Message-ID: <485301.rc2757748502@nixpkgs.nixlore.dev>
In-Reply-To: <485301.patch.987248f56a46@nixpkgs.nixlore.dev>
References: <485301@nixpkgs.nixlore.dev> <485301.patch.987248f56a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485301#discussion_r2757748502
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3dtiles/default.nix b/pkgs/development/python-modules/py3dtiles/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  };
> +
> +  nativeCheckInputs = [
> +    pytest-benchmark
> +    pytest-cov-stub
> +    pytestCheckHook
> +  ]
> +  ++ (with finalAttrs.passthru.optional-dependencies; ply ++ las ++ ifc);

[The doc says](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-overview):

> Dependencies needed only to run tests are similarly classified between native (executed during build) and non-native (executed at runtime):
> 
>     nativeCheckInputs for test tools needed on $PATH (such as ctest) and [setup hooks](https://nixos.org/manual/nixpkgs/stable/#ssec-setup-hooks) (for example [pytestCheckHook](https://nixos.org/manual/nixpkgs/stable/#python))
> 
>     checkInputs for libraries linked into test executables (for example the qcheck OCaml package)

I'd have added the optional dependencies in `checkInputs` and not `nativeCheckInputs`.
