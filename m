From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchmd-net: init at 3.0.3
Date: Wed, 10 Jun 2026 22:05:01 +0000
Message-ID: <530415.rc3391822759@nixpkgs.nixlore.dev>
In-Reply-To: <530415.patch.bda7bbcd0da5@nixpkgs.nixlore.dev>
References: <530415@nixpkgs.nixlore.dev> <530415.patch.bda7bbcd0da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530415#discussion_r3391822759
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmd-net/default.nix b/pkgs/development/python-modules/torchmd-net/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  nativeCheckInputs = [
> +    pytest-xdist
> +    pytestCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  checkInputs = lib.optionals stdenv.cc.isClang [
> +    # torch._inductor.exc.InductorError: CppCompileError: C++ compile error

torch inductor is compiling stuff at runtime right? We shall look into how to best handle this.
