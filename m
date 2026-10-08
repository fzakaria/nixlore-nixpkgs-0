From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oclgrind: init at 26.03.1
Date: Thu, 08 Oct 2026 11:52:12 +0000
Message-ID: <502477.rc4218559756@nixpkgs.nixlore.dev>
In-Reply-To: <502477.rc4188654613@nixpkgs.nixlore.dev>
References: <502477@nixpkgs.nixlore.dev> <502477.rc4188654613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502477#discussion_r4218559756
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/oclgrind/package.nix b/pkgs/by-name/oc/oclgrind/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [
> +    llvmPackages_22.llvm
> +    llvmPackages_22.clang-unwrapped
> +    readline
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCLANG_ROOT=${llvmPackages_22.clang-unwrapped}"

`lib.cmakeString` doesn't exist, and `lib.cmakeFeature` will fail `assert (isString value)`. What's the motivation behind this suggestion?
