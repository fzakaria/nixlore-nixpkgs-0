From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaraco-path: unbreak on darwin
Date: Sun, 22 Nov 2026 01:38:06 +0000
Message-ID: <585954.rc4655976329@nixpkgs.nixlore.dev>
In-Reply-To: <585954.patch.87561edd2f75@nixpkgs.nixlore.dev>
References: <585954@nixpkgs.nixlore.dev> <585954.patch.87561edd2f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585954#discussion_r4655976329
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
> @@ -21,16 +22,31 @@ buildPythonPackage rec {
> [...]
> +
> +  pythonRemoveDeps = lib.optionals stdenv.hostPlatform.isDarwin [ "pyobjc" ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  # test_is_hidden_Darwin assumes ~/Library exists and is hidden, which is not
> +  # true in the Nix build sandbox.
> +  disabledTests = [ "test_is_hidden_Darwin" ];

should only be disabled on Darwin
