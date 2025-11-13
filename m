From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shader-slang: 2025.21.1 -> 2025.22, add test for creating executables
Date: Thu, 13 Nov 2025 02:04:04 +0000
Message-ID: <460184.rc2520832024@nixpkgs.nixlore.dev>
In-Reply-To: <460184.patch.0d20b3141734@nixpkgs.nixlore.dev>
References: <460184@nixpkgs.nixlore.dev> <460184.patch.0d20b3141734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460184#discussion_r2520832024
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -119,9 +129,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          }
> +          EOF
> +
> +          ${lib.getExe finalAttrs.finalPackage} hello.slang -target executable -o hello
> +          ./hello | grep "Hello, world!"
> +
> +          touch $out
> +        '';

I'm pretty new to writing tests in Nixpkgs; is it conventional to write things all in one Bash script with here-strings like this, or would it be more idiomatic to split into a couple more derivations like this? (obviously this would also require adding `runCommand` and `writeText` as dependencies at the top of this file)

```suggestion
    tests.hello =
      let
        helloSlang = writeText "hello.slang" ''
          export __extern_cpp int main()
          {
              printf("Hello, world!\n");
              return 0;
          }
        '';
        helloExe = runCommandCC "compile-hello-world" { hardeningDisable = [ "format" ]; } ''
          ${lib.getExe finalAttrs.finalPackage} ${helloSlang} -target executable -o $out
        '';
      in
      runCommand "hello-world" { } ''
        ${helloExe} | grep "Hello, world!"
        touch $out
      '';
```
