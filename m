From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 22 Sep 2025 14:04:02 +0000
Message-ID: <441728.rc2368582769@nixpkgs.nixlore.dev>
In-Reply-To: <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2368582769
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -78,13 +100,51 @@ buildPythonPackage rec {
>      "torch"
>    ];
>  
> +  # Provide C compiler at runtime for Triton JIT.
> +  propagatedBuildInputs = [
> +    stdenv.cc

```
$ nix eval -f '<nixpkgs>' --argstr crossSystem aarch64-linux stdenv.cc.name
nix-repl> __splicedPackages.stdenv.cc ? __spliced
false
```
Not the compiler you want to propagate. Besides, maybe better not to force the compiler into the closure (I don't disagree the UX is problemtic)
