From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.darcs: drop unused fgl
Date: Sat, 25 Jul 2026 03:38:32 +0000
Message-ID: <543351.c5076730302@nixpkgs.nixlore.dev>
In-Reply-To: <543351@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351#issuecomment-5076730302
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whenever I contribute somewhere I make sure to put in the effort to learn about the style used by the maintainers.

This is right above my code & what I copied style-wise so it doesn’t make a lot of sense to assert any style issue when that style is inconsistent (but also to say that I wasn’t following style when I copied a nearby pattern):
```nix
  # Fixes compilation with GHC 9.0 and above
  # https://hub.darcs.net/shelarcy/regex-compat-tdfa/issue/3
  regex-compat-tdfa =
    appendPatches
      [
        ./patches/regex-compat-tdfa-ghc-9.0.patch
      ]
      (
        overrideCabal {
          # Revision introduces bound base < 4.15
          revision = null;
          editedCabalFile = null;
        } super.regex-compat-tdfa
      );

  darcs = appendPatches [
    # Cabal 3.12 support in Setup.hs
```
>  I expect maintainers to tell me if they'd like it different

I don’t. When I get a patch to my project that doesn’t match my style preference, I don’t make that the contributor’s burden unless they are clearly in this project for the long haul. I thank them, fix up their commit as it isn’t their fault, then merge (& hopefully release) as soon as I am able.

> I find this comment of yours inconsiderate.

The word used was “consider” so I explained why I considered but then went against that consideration (with good reason, else I would’ve changed it—& eventually did anyways) to be told it wasn’t just something to “consider” but a mandate—to which I find that lack of true intent “inconsiderate” towards me (which is why I needed to vent).

If `lib.pipe` is going to be a style that is enforced then if it isn’t asserted with some test, it should at least be fixed thru this file. Doesn’t `pipe`: regex-compat-tdfa, stack, hourglass, tlib, ixset-typed, chatter, ShellCheck… & more
