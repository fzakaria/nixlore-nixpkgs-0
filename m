From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: fix finalAttrs compatibility
Date: Sat, 16 May 2026 00:45:01 +0000
Message-ID: <519440.rc3251680558@nixpkgs.nixlore.dev>
In-Reply-To: <519440.rc3246109576@nixpkgs.nixlore.dev>
References: <519440@nixpkgs.nixlore.dev> <519440.rc3246109576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519440#discussion_r3251680558
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
> @@ -112,7 +112,10 @@ rec {
>      };
>  
>      is_it_okay_with_arbitrary_envs = "shonuff";
> -  };
> +
> +    # finalAttrs proof-of-life
> +    passthru.version = finalAttrs.version;

Not sure this one's necessary unless I'm misunderstanding you.

This is just one of a few hardcoded tests of resholve's Nix API, so I'm updating one to use finalAttrs as a smoke test. It isn't trying to assert any specific thing about the version.

Wtihout the fixes here, it barfs:
```
$ nix-build -A resholve.tests.module1
error:
       … from call site
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/test.nix:85:13:
           84| rec {
           85|   module1 = resholve.mkDerivation(finalAttrs: {
             |             ^
           86|     pname = "testmod1";

       … while evaluating the value passed for the lambda argument
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:223:5:
          222|   mkDerivation =
          223|     {
             |     ^
          224|       pname,

       error: expected a set but found a function: «lambda @ /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/test.nix:85:35»
```
`version` is set in the test, so it works there. If it weren't, it'd do something like:
```
 $ nix-build -A resholve.tests.module1
error:
       … while evaluating the 'name' attribute of a derivation

       … while evaluating a branch condition
         at /Users/abathur/work/nixpkgs/lib/strings.nix:2903:5:
         2902|     # First detect the common case of already valid strings, to speed those up
         2903|     if stringLength string <= 207 && okRegex string != null then
             |     ^
         2904|       unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /Users/abathur/work/nixpkgs/lib/strings.nix:2903:35:
         2902|     # First detect the common case of already valid strings, to speed those up
         2903|     if stringLength string <= 207 && okRegex string != null then
             |                                   ^
         2904|       unsafeDiscardStringContext string

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'barf' missing
       at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/test.nix:115:24:
          114|     # finalAttrs proof-of-life
          115|     passthru.version = finalAttrs.barf;
             |                        ^
          116|   });
```
