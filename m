From: "mirror230469" <mirror230469@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: profanity: 101th history line (Buffer?) always get deleted
Date: Tue, 21 Oct 2025 12:13:58 +0000
Message-ID: <439909.c3426293651@nixpkgs.nixlore.dev>
In-Reply-To: <439909@nixpkgs.nixlore.dev>
References: <439909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439909#issuecomment-3426293651
X-GitHub-Login: mirror230469
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even `-l DEBUG` shows similar logs.
I would like to bisect it to find the commit causing the problem, but I can only package profanity unless it is a release. If it is an individual commit, it failed.
Would you mind helping me how to package it for bisect? Thanks

I am using this for overlay
```nix
  final: prev: {
    profanity = prev.profanity.overrideAttrs (
      finalAttrs: prevAttrs: {
        version = "0.14.0";
        src = prev.fetchFromGitHub {
          owner = "profanity-im";
          repo = "profanity";
          rev = "2ec94064ed341f0ea5b197a283c6ebfb15716bd0";
          hash = "sha256-2Ky6skr9haepEZ7iKnmXIJh0MBOA0QTAt6w3Fs9YdnE=";
        };
      }
    );
  };
```

and get the error:

```
> configure: Summary of build options:
> PLATFORM                   : linux-gnu
> PACKAGE_STATUS             : development
> LIBS                       : -L/nix/store/svl12332fv5skndwxvsqw0w1i3xy4viv-glib-2.84.3/lib -lglib-2.0 -L/nix/store/svl12332fv5skndwxvsqw0w1i3xy4viv-glib-2.84.3/lib -lgio-…
> Install themes             : true
> Themes path                : ${pkgdatadir}/themes
> Icons path                 : ${pkgdatadir}/icons
> Global Python plugins path : ${pkgdatadir}/plugins
> Global C plugins path      : ${pkglibdir}/plugins
> CFLAGS                     : -I/nix/store/h2ksq6gwi83knd5d9gcrlqlnmpfi4dpq-gpgme-1.24.2-dev/include -I/nix/store/xs3l4yq5a2v98l67x3shvp8gifrwx8da-libassuan-3.0.2-dev/incl…
> CPPFLAGS                   :
> LDFLAGS                    :  -export-dynamic
> LIBS                       : -L/nix/store/svl12332fv5skndwxvsqw0w1i3xy4viv-glib-2.84.3/lib -lglib-2.0 -L/nix/store/svl12332fv5skndwxvsqw0w1i3xy4viv-glib-2.84.3/lib -lgio-…
>
> Run `make' to build profanity
> Running phase: buildPhase
> build flags: -j12 SHELL=/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash
> make: *** No rule to make target '.git/HEAD', needed by 'src/gitversion.h.in'.  Stop.
```
