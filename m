From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Wed, 04 Mar 2026 10:31:28 +0000
Message-ID: <495715.c3996642987@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#issuecomment-3996642987
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK it LGTM now, but: The `aporetic-bin` package fails to build with this PR:

```
Running phase: unpackPhase
unpacking source archive /nix/store/s2hwwkdq3w68xy6k573izf5syjxsq1pj-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-serif-normalbolditalic.ttf' with './aporetic-serif/TTF-Unhinted/aporetic-serif-normalbolditalic.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-serif-normalregularupright.ttf' with './aporetic-serif/TTF-Unhinted/aporetic-serif-normalregularupright.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-serif-normalboldupright.ttf' with './aporetic-serif/TTF-Unhinted/aporetic-serif-normalboldupright.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-serif-normalregularitalic.ttf' with './aporetic-serif/TTF-Unhinted/aporetic-serif-normalregularitalic.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-sans-mono-normalbolditalic.ttf' with './aporetic-sans-mono/TTF/aporetic-sans-mono-normalbolditalic.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-sans-mono-normalregularupright.ttf' with './aporetic-sans-mono/TTF/aporetic-sans-mono-normalregularupright.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-sans-mono-normalregularitalic.ttf' with './aporetic-sans-mono/TTF/aporetic-sans-mono-normalregularitalic.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-sans-mono-normalboldupright.ttf' with './aporetic-sans-mono/TTF/aporetic-sans-mono-normalboldupright.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-sans-normalbolditalic.ttf' with './aporetic-sans/TTF-Unhinted/aporetic-sans-normalbolditalic.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-sans-normalboldupright.ttf' with './aporetic-sans/TTF-Unhinted/aporetic-sans-normalboldupright.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-sans-normalregularupright.ttf' with './aporetic-sans/TTF-Unhinted/aporetic-sans-normalregularupright.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-sans-normalregularitalic.ttf' with './aporetic-sans/TTF-Unhinted/aporetic-sans-normalregularitalic.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-serif-mono-normalregularupright.ttf' with './aporetic-serif-mono/TTF/aporetic-serif-mono-normalregularupright.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-serif-mono-normalregularitalic.ttf' with './aporetic-serif-mono/TTF/aporetic-serif-mono-normalregularitalic.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-serif-mono-normalboldupright.ttf' with './aporetic-serif-mono/TTF/aporetic-serif-mono-normalboldupright.ttf'
install: will not overwrite just-created '/nix/store/ff50w9prdnqsy7jyxnbdy60mvxkq22lc-aporetic-bin-1.2.0/share/fonts/truetype/aporetic-serif-mono-normalbolditalic.ttf' with './aporetic-serif-mono/TTF/aporetic-serif-mono-normalbolditalic.ttf'
```

And, I notice quiet a few differences when comparing the outputs of this command (Note that `aporetic-bin` is removed from this list due to the failure above):

```sh
tree $(nom build -Lf. --print-out-paths --no-link amiri font-awesome helvetica-neue-lt-std hermit khmeros league-gothic league-spartan liberastika liberation-sans-narrow libre-franklin linja-pi-pu-lukin nerd-fonts penna roboto-mono roboto-serif rounded-mgenplus shabnam-fonts source-han-code-jp source-han-sans{,-vf-{o,t}tf} source-han-serif{,-vf-{o,t}tf} ubuntu-classic vollkorn)
```

Many of these differences I guess seem harmless, as `fontconfig` always searches for fonts recursively, but I think we need to give these differences our attention.
