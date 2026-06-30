From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: add xtensa + esp
Date: Tue, 30 Jun 2026 20:07:36 +0000
Message-ID: <537158.rc3501536719@nixpkgs.nixlore.dev>
In-Reply-To: <537158.rc3501416482@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev> <537158.rc3501416482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158#discussion_r3501536719
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -856,8 +863,16 @@ rec {
>            secondComponent = elemAt l 1;
>            thirdComponent = elemAt l 2;
>          in
> +        # cpu-vendor-abi
> +        if secondComponent == "esp" then

That won’t evaluate since `elf` matches `linuxComponents` in the `||` of the next branch

```console
$ nix-instantiate --eval --strict -E '(import ./lib).systems.parse.mkSystemFromString "xtensa-esp-elf"'

error:
       … in the condition of the assert statement
         at nixpkgs/lib/systems/parse.nix:793:5:
          792|     components:
          793|     assert verify components;
             |     ^
          794|     components

       … in the left operand of the AND (&&) operator
         at nixpkgs/lib/systems/parse.nix:783:67:
          782|       }:
          783|       verifyCpu cpu && verifyVendor vendor && verifyKernel kernel && verifyAbi abi;
             |                                                                   ^
          784|   };

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Unknown kernel: esp
```
