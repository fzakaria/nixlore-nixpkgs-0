From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chickenPackages.chickenEggs: update
Date: Thu, 04 Sep 2025 14:42:21 +0000
Message-ID: <439007.c3254068368@nixpkgs.nixlore.dev>
In-Reply-To: <439007@nixpkgs.nixlore.dev>
References: <439007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439007#issuecomment-3254068368
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to break `nixpkgs-review` eval on Darwin:

```
       … while evaluating a path segment
         at /Users/emily/.cache/nixpkgs-review/rev-2b961e85b122cfede8bd81ac81d407dc574ad31f-2/nixpkgs/pkgs/development/compilers/chicken/5/overrides.nix:94:10:
           93|     // (addToCscOptions [
           94|       "-I${(lib.getDev pkgs.libglut)}/include"
             |          ^
           95|       "-I${(lib.getDev pkgs.libGL)}/include"

       error: cannot coerce null to a string: null
```

Wondering how the above `nixpkgs-review` runs and CI didn’t catch that. It does have `brokenOnDarwin` (though I wonder if it’s really broken – if it’s just about the deps, then these can be omitted on Darwin as they are built in to the SDK), but eval seems unhappy regardless. cc @wolfgangwalther?

Edit: Ah, I guess the `nixpkgs-review` runs are probably downstream of CI here, since probably few people use local evaluation any more.
