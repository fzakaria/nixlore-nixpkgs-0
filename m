From: "tym2k1" <tym2k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage: requireSageTests defaults to true, forcing sage-tests builds
Date: Mon, 29 Jun 2026 15:15:15 +0000
Message-ID: <536700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536700
X-GitHub-Login: tym2k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `sage` package always evaluates and builds `sage-tests` when `requireSageTests = true` (the default), because [`sage-tests` is included in `buildInputs`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sa/sage/sage.nix#L23-L27)

As a result, installing `nixpkgs#sage` also builds `sage-tests`, even though the resulting sage package does not use any artifacts produced by `sage-tests`.

The comment in the derivation already notes this:

```nix
# This is a hack to make sure sage-tests is evaluated. It doesn't actually
# produce anything of value, it just decouples the tests from the build.
```

This significantly increases build time for users who simply want to install and use sagemath (several minutes to 30+).

This has been discussed to some extent at https://github.com/NixOS/nixpkgs/issues/55648.

### Steps to reproduce

```sh
nix build nixpkgs#sage
```
observe that sage-tests is built as part of the dependency graph.
```
$ nix build nixpkgs#sage -L
sage-tests> Running phase: patchPhase
sage-tests> Running phase: updateAutotoolsGnuConfigScriptsPhase
sage-tests> Running phase: configurePhase
sage-tests> Running phase: buildPhase
sage-tests> Running phase: installPhase
sage-tests> Running phase: fixupPhase
sage-tests> shrinking RPATHs of ELF executables and libraries in /nix/store/1v977dwhrcnjl4h7wh7f5k54qczh5qpp-sage-tests-10.7
sage-tests> checking for references to /build/ in /nix/store/1v977dwhrcnjl4h7wh7f5k54qczh5qpp-sage-tests-10.7...
sage-tests> patching script interpreter paths in /nix/store/1v977dwhrcnjl4h7wh7f5k54qczh5qpp-sage-tests-10.7
sage-tests> stripping (with command strip and flags -S -p) in  /nix/store/1v977dwhrcnjl4h7wh7f5k54qczh5qpp-sage-tests-10.7/bin
sage-tests> Running phase: installCheckPhase
sage-tests> Running sage tests with arguments  --long --all
sage-tests> Running doctests with ID 2026-06-29-14-45-55-bba85fc3.
sage-tests> Running with SAGE_LOCAL='/nix/store/pjg3d95fgb7iw39f0ljdjxw6gxffwcnf-python3-3.13.12-env' and SAGE_VENV='/nix/store/pjg3d95fgb7iw39f0ljdjxw6gxffwcnf-python3-3.13.12-env'
sage-tests> Using --optional=sage
sage-tests> Features to be detected: 4ti2,SAGE_SRC,benzene,bliss,buckygen,conway_polynomials,coxeter3,csdp,cvxopt,cvxopt,database_cremona_ellcurve,database_cremona_mini_ellcurve,database_cubic_hecke,database_ellcurves,database_graphs,database_jones_numfield,database_knotinfo,dot2tex,dvipng,ecm,flatter,fpylll,fricas,gap_package_atlasrep,gap_package_design,gap_package_grape,gap_package_guava,gap_package_hap,gap_package_polenta,gap_package_polycyclic,gap_package_qpa,gap_package_quagroup,gfan,giac,glucose,graphviz,imagemagick,info,ipython,jmol,jupymake,jupyter_sphinx,kenzo,kissat,latte_int,lrcalc_python,lrslib,mathics,matroid_database,mcqd,meataxe,meson_editable,mpmath,msolve,nauty,networkx,numpy,palp,pandoc,pdf2svg,pdftocairo,pexpect,phitigra,pillow,plantri,polytopes_db,polytopes_db_4d,pplpy,primecountpy,ptyprocess,pycosat,pycryptosat,pynormaliz,pyparsing,python_igraph,requests,rpy2,rubiks,sage.combinat,sage.geometry.polyhedron,sage.graphs,sage.groups,sage.libs.braiding,sage.libs.ecl,sage.libs.flint,sage.libs.gap,sage.libs.giac,sage.libs.homfly,sage.libs.linbox,sage.libs.m4ri,sage.libs.ntl,sage.libs.pari,sage.libs.singular,sage.misc.cython,sage.modular,sage.modules,sage.numerical.mip,sage.plot,sage.rings.complex_double,sage.rings.finite_rings,sage.rings.function_field,sage.rings.number_field,sage.rings.padics,sage.rings.polynomial.pbori,sage.rings.real_double,sage.rings.real_mpfr,sage.sat,sage.schemes,sage.symbolic,sage_numerical_backends_coin,sagemath_doc_html,scipy,singular,sirocco,sloane_database,sphinx,symengine_py,sympy,tdlib,threejs,topcom
(...)
```

### Expected behaviour

The default value of `requireSageTests` should be false, so that installing or building `nixpkgs#sage` does not unnecessarily build sage-tests while allowing it to still be enabled for CI/Hydra.

Until then, `requireSageTests` can be overridden when defining the package. For my setup I achieved this as follows:
```nix
{ self, inputs, ... }: {
  flake.nixosModules.cli-tools = { pkgs, lib, ... }: {
    environment.systemPackages =
      [ self.packages.${pkgs.stdenv.hostPlatform.system}.myCli ];
  };
  perSystem = { pkgs, self', ... }:
    let
      myPkgs = pkgs.extend (final: prev: {
        sage = prev.sage.override {
          requireSageTests = false;
        };
      });
in {
    packages.myCli = myPkgs.writeShellApplication {
      name = "my-cli";

      runtimeInputs = with myPkgs; [
        self'.packages.myFish
       # Other packages for my dev environment 
       # (...) 
        sage
      ];

      text = ''exec ${self'.packages.myFish}/bin/fish -i'';
    };
  };
}
```

Can be also found [here](https://github.com/tym2k1/nix-infra/blob/main/modules/features/cli/cli.nix) or ran via
```
nix run github:tym2k1/nix-infra#myCli
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm not a `nixpkgs` maintainer so I have limited knowledge on Hydra internals. However I haven't encountered another package in `nixpkgs` that unconditionally builds its test derivation as part of the package itself, which is why this behavior stood out to me.

If I'm missing some rationale for `requireSageTests = true` being the default, or if this concern has already been addressed elsewhere, I'd appreciate any clarification.

### System metadata

```sh
$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05.20260328.8110df5`
 - multi-user?: `yes`- sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tym2k1/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tym2k1/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tym2k1/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tym2k1/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yhxr3nnfw197ghny11zj96d2yysdxc6p-lix-2.94.1/share`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`
```

### Notify maintainers

@timokau @7c6f434c @collares

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536700
