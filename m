From: "dodomorandi" <dodomorandi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix php-gd function detection in cross-compilation
Date: Sat, 27 Jun 2026 06:59:34 +0000
Message-ID: <516877.rc3485503027@nixpkgs.nixlore.dev>
In-Reply-To: <516877.rc3242278727@nixpkgs.nixlore.dev>
References: <516877@nixpkgs.nixlore.dev> <516877.rc3242278727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516877#discussion_r3485503027
X-GitHub-Login: dodomorandi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -486,11 +491,54 @@ lib.makeScope pkgs.newScope (
> [...]
> -              ];
> +              configureFlags =
> +                let
> +                  createGdImageVariable = format: "php_cv_lib_gd_gdImageCreateFrom${format}=yes";
> +                  gdImageVariableIfBuildInputs =
> +                    { gdLib, variableSuffix }@args:
> +                    let
> +                      hasSameLibName = lib: lib.name == gdLib.name;

I am sorry but I am still not able to understand how you would change the approach. Let me try to go step by step so you can help me the misunderstanding.

Let's start by this:
> Or you do lib.findFirst (x: getName x == getName libpng) null gd.buildInputs to use the build input directly from gd

You are saying this because
> you'd use the actual package rather than only comparing names

But you are still comparing names to get the package, which is what I am doing. Let me explain what I am doing in a better way. I have to add the parameter `php_cv_lib_gd_gdImageCreateFrom${XXX}=yes` to the compilation whenever the library `XXX` has been used to compile `gd`.

Let's say we are evaluating `libpng`, which requires `php_cv_lib_gd_gdImageCreateFromPng=yes` to be added. This means that the parameter this parameter needs to be added if _some kind of `libpng`_ is available inside `gd.buildInputs`. Let's try to compare your approach to what I have:

Your suggestion
```nix
lib.findFirst (x: getName x == getName libpng) null gd.buildInputs
```

Relevant part in my proposed code:
```nix
gdImageVariableIfBuildInputs =
  { gdLib, variableSuffix }@args:
  let
    hasSameLibName = with lib; dep: getName dep == getName gdLib;
    dependsOnLib = builtins.any hasSameLibName gd.buildInputs;
  in
  lib.optional dependsOnLib (createGdImageVariable variableSuffix);
```

In our example case `gdLib = libpng` and `variableSuffix = "Png"`, so we have:
```nix
let
  hasSameLibName = with lib; dep: getName dep == getName libpng;
  dependsOnLib = builtins.any hasSameLibName gd.buildInputs;
in
lib.optional dependsOnLib (createGdImageVariable "Png");
```

So, you can already see that your suggestion becomes
```nix
lib.findFirst hasSameLibName null gd.buildInputs
```
Do you agree?

Moreover, you are finding the first package that matches, but, as I said, I just want to know if the library is in the `buildInputs` because we have to add or not to add `php_cv_lib_gd_gdImageCreateFromPng`. So, I can imagine that you would do:
```nix
dependsOnLib = (lib.findFirst hasSameLibName null gd.buildInputs) != null
```
But at this point you can easily realize that this expresses `builtins.any`, which makes you suggestion exactly the same as my code.

About your other point:
> I think a simple thing to do here would be to assert lib.assertMsg (builtins.elem libpng gdlib.buildInputs) "some error msg"; somewhere in there.

I am not sure if you are suggesting me to bail out if the library (let's say `libpng` in our case) is not found or if I should just compare the library and not its name. I will try to respond to both:
1. I don't want to trigger an error if the `libpng` (or any other lib) has been removed from `gd.buildInputs`, I am just omitting them (consider that in the current state all of them are omitted if you cross compile, because of the issue I linked)
2. AFAIK it does not work, I initially tried to directly compare the packages instead of their name but I had to change my approach.
