From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lisp-modules: set lisp attrs in passthru
Date: Sat, 02 Aug 2025 10:27:01 +0000
Message-ID: <429897.c3146420709@nixpkgs.nixlore.dev>
In-Reply-To: <429897@nixpkgs.nixlore.dev>
References: <429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429897#issuecomment-3146420709
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A bit of design exploration: in principle, one also replace wrapLisp with lispPassthru and just assign it

Hmm, that even solves the infinite recursion problem.

Something like this.

```
# nix-cl.nix

  [...]
  
  lispPassthru = finalLisp: {
    pkgs = commonLispPackagesFor { pkg = finalLisp; asdf = asdf_3_3; };
    withPackages = lispWithPackages finalLisp.pkgs;
  };

  wrapLisp =
    {
      pkg,
      faslExt ? null, # Deprecated
      program ? pkg.meta.mainProgram or pkg.pname,
      flags ? [ ],
      asdf ? pkgs.asdf_3_3,
      packageOverrides ? (self: super: { }),
      justPassthru ? false,
    }:
    if justPassthru
    then lispPassthru pkg
    else pkg.overrideAttrs (final: prev: {
      passthru = lispPassthru final.finalPackage;
    });

in
wrapLisp
```

```
# sbcl/default.nix

  passthru = wrapLisp {
    pkg = self.finalPackage;
    justPassthru = true;
  };
```

I'm just trying to figure out how to not remove `wrapLisp` after all - keeps old code working. 

In hindsight, returning just a function from a file is not so nice for future extensions. An attrset wrapping it would have been nice. Could have just added `lispPassthru` there, now. Now it'll have to go into a new file. Not that big of a deal, just not as pretty.

And wrapLisp should have used `overrideAttrs { passthru }`, not `//` from the beginning, I guess?
