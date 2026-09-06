From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-survival: 0.27.0 -> 0.28.0
Date: Sun, 06 Sep 2026 22:01:09 +0000
Message-ID: <558637.c5562479959@nixpkgs.nixlore.dev>
In-Reply-To: <558637@nixpkgs.nixlore.dev>
References: <558637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558637#issuecomment-5562479959
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says it cause eval failures in tests:

```
$ nix-instantiate -A python3Packages.scikit-survival.tests
error:
       … while evaluating the attribute 'full'
         at pkgs/development/python-modules/scikit-survival/default.nix:115:3:
          114|
          115|   passthru.tests.full = finalAttrs.finalPackage.overridePythonAttrs (old: {
             |   ^
          116|     pname = old.pname + "-full-tests";

       … while evaluating the attribute 'finalPackage.overridePythonAttrs'
         at pkgs/stdenv/generic/make-derivation.nix:236:40:
          235|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
          236|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
             |                                        ^
          237|       #              ^^^^

       error: attribute 'overridePythonAttrs' missing
       at pkgs/development/python-modules/scikit-survival/default.nix:115:25:
          114|
          115|   passthru.tests.full = finalAttrs.finalPackage.overridePythonAttrs (old: {
             |                         ^
          116|     pname = old.pname + "-full-tests";
```
