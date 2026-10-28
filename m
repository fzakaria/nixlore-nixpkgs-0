From: "happy-dude" <happy-dude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.3.1 -> 1.3.3
Date: Wed, 28 Oct 2026 12:34:19 +0000
Message-ID: <554724.c6469099975@nixpkgs.nixlore.dev>
In-Reply-To: <554724@nixpkgs.nixlore.dev>
References: <554724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554724#issuecomment-6469099975
X-GitHub-Login: happy-dude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the bump! cc @thoughtpolice

Since NixOS/nixpkgs#578893, `ocaml_pcre` is `broken = true; # stuck on legacy pcre`, so coccinelle doesn't evaluate on master:

```
error: Refusing to evaluate package 'ocaml4.14.4-pcre-8.0.5' … because it has problems:
       - broken: This package is broken.
```

This PR still uses `ocaml_pcre`, but 1.3.3 moved to pcre2 upstream (coccinelle/coccinelle@0af33438), so swapping the input is enough:

```diff
   buildInputs = with ocamlPackages; [
-    ocaml_pcre
+    pcre2
     parmap
     pyml
     stdcompat
   ];
```

Built on nixpkgs-unstable `f05535a0efcb` (x86_64-linux):

```
$ spatch --version | grep -i regular
Syntax of regular expressions: PCRE
$ ldd $(command -v spatch) | grep pcre
        libpcre2-8.so.0 => /nix/store/…-pcre2-10.49/lib/libpcre2-8.so.0
$ spatch --ctestall --batch_mode   # in a 1.3.3 checkout, ocamlopt on PATH
…
good = 763/763 + 21 known failures
All tests have passed, everything is fine :)
```

Same score as 1.3.3 built with its bundled pcre2. I only tried x86_64-linux.

`ocaml_pcre` still has other users (comby, mparser-pcre, inifiles, ocamlnet, janestreet 0.15–0.17), so dropping it is a separate change.

_Drafted with oh-my-pi/18.12.3 (claude-opus-5-5); I reviewed the change and the test results myself._
