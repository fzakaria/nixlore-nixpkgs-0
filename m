From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-oneapi.base: add stdenv / compiler wrapper
Date: Wed, 22 Apr 2026 11:32:36 +0000
Message-ID: <512223.rc3123607329@nixpkgs.nixlore.dev>
In-Reply-To: <512223.patch.dee374ebea96@nixpkgs.nixlore.dev>
References: <512223@nixpkgs.nixlore.dev> <512223.patch.dee374ebea96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512223#discussion_r3123607329
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-oneapi/tests.nix b/pkgs/development/libraries/intel-oneapi/tests.nix
> @@ -0,0 +1,117 @@
> [...]
> +  c-compile = kit.stdenv.mkDerivation {
> +    name = "intel-oneapi-test-c-compile";
> +    src = writeText "test.c" ''
> +      #include <stdio.h>
> +      int main() { printf("Hello from Intel C compiler!\n"); return 0; }
> +    '';
> +    dontUnpack = true;
> +    buildPhase = "icx $src -o test";

```suggestion
    buildPhase = "icx $src -o test";
    doCheck = true;
    checkPhase = "./test";
```
