From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: connman: Segmentation fault when running `connmanctl` interactively
Date: Sun, 03 May 2026 06:58:50 +0000
Message-ID: <480215.c4365607103@nixpkgs.nixlore.dev>
In-Reply-To: <480215@nixpkgs.nixlore.dev>
References: <480215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480215#issuecomment-4365607103
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the further investigation @maxbrunet 

AFAIU, updating readline in the release branch would cause a massive rebuild and since the 26.05 release coming I assume the maintainer would not want to backport the change.

For those who are on 25.11 and want to patch connman, they can follow Max's suggestion.

I decided to graft the readline patching functions and apply them explicitly rather than using unstable (see below). This works OK on my system.

``` nix
# configuration.nix
  nixpkgs.overlays = with builtins; [

    (final: prev: {
      connman = prev.connman.override {
        readline = prev.readline.overrideAttrs (oldAttrs: {
          # https://github.com/NixOS/nixpkgs/issues/480215#issuecomment-4019096024
          patches =
            let
              patch =
                nr: sha256:
                final.fetchurl {
                  url = "mirror://gnu/readline/readline-8.3-patches/readline83-${nr}";
                  inherit sha256;
                };
            in
            oldAttrs.patches ++ [
              (patch "002" "0wklr6h8p2nafk57wzz038j58a1bkrk1mbxsgjzxxxm9dcwn8wz2")
              (patch "003" "0afvmkj17wm1af0yrcayzzhzhmkwkackjlmidrsgcf6f04vf3pkj")
            ];
        });
     };
    )
```
