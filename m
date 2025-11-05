From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mopsa: fix propagated inputs
Date: Wed, 05 Nov 2025 20:33:13 +0000
Message-ID: <458538.c3493265562@nixpkgs.nixlore.dev>
In-Reply-To: <458538@nixpkgs.nixlore.dev>
References: <458538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458538#issuecomment-3493265562
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl this backport is a little hard to handle (i think) as there are 2 treewide commits ontop of this fix

- ee0866bddda29235c7c412a1596cfbe791273a81
- 7e7469589bda977d07ef0c6a9d73388ab532c55f

https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/ocaml-modules/mopsa/default.nix

https://github.com/NixOS/nixpkgs/commits/nixos-25.05/pkgs/development/ocaml-modules/mopsa/default.nix

as far as i know we shouldn't simply resolve the conflict and merge into release branch (we should only use `cherry-pick -x`?) even tho the conflict is trivial:
```diff
diff --cc pkgs/development/ocaml-modules/mopsa/default.nix
index f0f4196d3278,3975ee9ec968..000000000000
--- i/pkgs/development/ocaml-modules/mopsa/default.nix
+++ w/pkgs/development/ocaml-modules/mopsa/default.nix
@@@ -39,10 -39,7 +39,15 @@@ buildDunePackage rec
    buildInputs = [
      arg-complete
      camlidl
++<<<<<<< HEAD
 +    flint3
 +    libclang
++||||||| parent of 5c644ee90468 (ocamlPackages.mopsa: fix propagated inputs)
++    flint
++    libclang
++=======
++>>>>>>> 5c644ee90468 (ocamlPackages.mopsa: fix propagated inputs)
      mpfr
-     pplite
    ];

    propagatedBuildInputs = [
```
