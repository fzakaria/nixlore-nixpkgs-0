From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Tue, 29 Jul 2025 11:59:37 +0000
Message-ID: <428306.rc2239573117@nixpkgs.nixlore.dev>
In-Reply-To: <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2239573117
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    cp -r ${monorepoSrc}/llvm "$out"
> +    cp -r ${monorepoSrc}/clang "$out"
> +    cp -r ${monorepoSrc}/mlir "$out"
> +    cp -r ${monorepoSrc}/third-party "$out"
> +    chmod -R +w $out/llvm
> +  '';
> +
> +  patches = lib.optionals (lib.versionAtLeast release_version "19") [

```suggestion
  patches = [
```
