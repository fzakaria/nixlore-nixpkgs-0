From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libr3: migrate to pcre2 and modernize
Date: Sat, 30 May 2026 23:01:07 +0000
Message-ID: <526145.c4585092609@nixpkgs.nixlore.dev>
In-Reply-To: <526145@nixpkgs.nixlore.dev>
References: <526145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526145#issuecomment-4585092609
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I couldn't quite get this example to work but:
```
passthru.tests.consumer =
  let
    pname = "libr3-test";
    inherit (finalAttrs) version;
    src = ./test.c;
  in
    stdenv.mkDerivation {
      inherit pname version src;

      dontUnpack = true;

      buildInputs = [ finalAttrs.finalPackage ];

      nativeBuildInputs = [ pkg-config ];

      buildPhase = "cc $src -o test";
      installPhase = "mkdir -p $out/bin; mv test $out/bin/";
      checkPhase = "$out/bin/test";
    };
```
with the src as https://github.com/c9s/r3/blob/2.0/examples/simple.c

It wouldn't compile unless I added pcre2 to the `buildInputs`, so I though propagated was correct here...

But when I compile I get these linking errors:
```
Running phase: buildPhase
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: /build/ccWykxsx.o: in function `main':
33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x20): undefined reference to `r3_tree_create'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x45): undefined reference to `r3_tree_insert_pathl_ex'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x69): undefined reference to `r3_tree_insert_pathl_ex'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x8d): undefined reference to `r3_tree_insert_pathl_ex'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0xb1): undefined reference to `r3_tree_insert_pathl_ex'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0xd5): undefined reference to `r3_tree_insert_pathl_ex'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: /build/ccWykxsx.o:33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0xf9): more undefined references to `r3_tree_insert_pathl_ex' follow
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: /build/ccWykxsx.o: in function `main':
33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x371): undefined reference to `r3_tree_compile'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x394): undefined reference to `r3_tree_matchl'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x3a5): undefined reference to `match_entry_createl'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x3ba): undefined reference to `r3_tree_matchl'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x3de): undefined reference to `match_entry_free'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: 33gx9q8v6xsa2ysf9rq6gkqv5wlvq07x-test.c:(.text.startup+0x3e6): undefined reference to `r3_tree_free'
```

so I'm not confident that this package is actually being compiled correctly. You may have more insight into what's going on here
