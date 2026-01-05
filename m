From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pypyPackages` & `python2Packages` cannot instantiate expressions with fixed-point arguments to `buildPython*`
Date: Mon, 05 Jan 2026 17:45:23 +0000
Message-ID: <477098.c3711449286@nixpkgs.nixlore.dev>
In-Reply-To: <477098@nixpkgs.nixlore.dev>
References: <477098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477098#issuecomment-3711449286
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see, there's `pypyPackages` and `pypy3Packages`, and the latter works for `pypy3Packages.inject`. @trofi originally requested to be able to instantiate `pypyPackages.beets`, but I'm not sure why they don't work hard on making `nix-instantiate -A pypy3Packages.beets` work. Currently it fails to evaluate due to:
```nix
error:
       … while evaluating the attribute 'drvPath'
         at /home/doron/repos/nixpkgs/lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /home/doron/repos/nixpkgs/lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: mypy-1.17.1 not supported for interpreter pypy3.11
```
