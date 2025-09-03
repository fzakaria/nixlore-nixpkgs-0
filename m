From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Wed, 03 Sep 2025 13:56:37 +0000
Message-ID: <435249.rc2319073998@nixpkgs.nixlore.dev>
In-Reply-To: <435249.rc2314176499@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.rc2314176499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2319073998
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -139,15 +116,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      name = "meson-tests";
> +      repo = "meson-tests";
> +      owner = "muon-build";
> +      rev = "db92588773a24f67cda2f331b945825ca3a63fa7";
> +      hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
> +    };
> +  };
> +  passthru.updateScript = callPackage ./update.nix { };

This doesn't seem to work for me?
```console
$ nix-build . -A muonStandalone
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'muon-embedded-samurai-0.5.0'
         whose name attribute is located at /home/winston/Code/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'srcs' of derivation 'muon-embedded-samurai-0.5.0'
         at /home/winston/Code/nixpkgs/pkgs/by-name/mu/muon/package.nix:23:3:
           22|
           23|   srcs = {
             |   ^
           24|     muon-src = fetchFromSourcehut {

       error: cannot coerce a set to a string: { meson-docs = «thunk»; meson-tests = «thunk»; muon-src = «thunk»; }
```
I also can't find an example of this being used: https://github.com/search?q=repo%3Anixos%2Fnixpkgs%20%22srcs%20%3D%20%7B%22&type=code&p=3
the only occurrences for `srcs` attrsets seem to be in `let...in`s, `passthru`, or similar, unless I missed one
