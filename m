From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perseus
Date: Sat, 07 Mar 2026 16:32:17 +0000
Message-ID: <497618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497618
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build .\#perseus`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
> Complexes/CToplex.hpp:64:34:   required from 'void CToplex<C, PS, BT>::insertFacePairOf(Cell<C, BT>*, std::vector<long int>*, Point<PS>*, Point<PS>*, C) [with C = int; PS = int; BT = int]'
       >    64 |                 ancfind = addfind->second->find(anc1);
       >       |                           ~~~~~~~~~~~~~~~~~~~~~^~~~~~
       > Complexes/CToplex.hpp:136:3:   required from 'bool CToplex<C, PS, BT>::singleCubeFaces(typename std::map<std::vector<long int>*, std::map<Point<PS>*, Cell<C, BT>*, ptcomplex<PS> >*, addcomp>::reverse_iterator, typename std::map<Point<PS>*, Cell<C, BT>*, ptcomplex<PS> >::iterator) [with C = int; PS = int; BT = int; typename std::map<std::vector<long int>*, std::map<Point<PS>*, Cell<C, BT>*, ptcomplex<PS> >*, addcomp>::reverse_iterator = std::reverse_iterator<std::_Rb_tree_iterator<std::pair<std::vector<long int>* const, std::map<Point<int>*, Cell<int, int>*, ptcomplex<int>, std::allocator<std::pair<Point<int>* const, Cell<int, int>*> > >*> > >; typename std::map<Point<PS>*, Cell<C, BT>*, ptcomplex<PS> >::iterator = std::_Rb_tree<Point<int>*, std::pair<Point<int>* const, Cell<int, int>*>, std::_Select1st<std::pair<Point<int>* const, Cell<int, int>*> >, ptcomplex<int>, std::allocator<std::pair<Point<int>* const, Cell<int, int>*> > >::iterator]'
       >   136 |                 insertFacePairOf(curcube, faceaddin, faceanch1, faceanch2, coeff);
       >       |                 ^~~~~~~~~~~~~~~~
       > Complexes/CToplex.hpp:183:5:   required from 'void CToplex<C, PS, BT>::addCubeFaces() [with C = int; PS = int; BT = int]'
       >   183 |                                 singleCubeFaces(additer,rgiter);
       >       |                                 ^~~~~~~~~~~~~~~
       > Complexes/CToplex.hpp:481:2:   required from 'std::pair<long int, bool> CToplex<C, PS, BT>::makeFromFile(std::ifstream&) [with C = int; PS = int; BT = int; std::ifstream = std::basic_ifstream<char>]'
       >   481 |         addCubeFaces();
       >       |         ^~~~~~~~~~~~
       > Pers.cpp:588:43:   required from here
       >   588 |         pair<num,bool> iores = mytop.makeFromFile(inf);
       >       |                                ~~~~~~~~~~~~~~~~~~^~~~~
       > /nix/store/d7lz8hgg8cky6g51wj52nhibm5iakpix-gcc-15.2.0/include/c++/15.2.0/bits/stl_tree.h:2604:36: error: no match for call to '(const ptcomplex<int>) (Point<int>* const&, Point<int>* const&)'
       >  2604 |         if (!_M_impl._M_key_compare(_S_key(__x), __k))
       >       |              ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
       > Cells/Point.h:107:8: note: there is 1 candidate
       >   107 | struct ptcomplex
       >       |        ^~~~~~~~~
       > Cells/Point.h:109:14: note: candidate 1: 'bool ptcomplex<PS>::operator()(Point<PS>*, Point<PS>*) [with PS = int]' (near match)
       >   109 |         bool operator ()(Point<PS>* p, Point<PS>* q)
       >       |              ^~~~~~~~
       > Cells/Point.h:109:14: note: passing 'const ptcomplex<int>*' as 'this' argument discards qualifiers
```
### Additional context

I don't know what the author of the code was trying to do at `CToplex.hpp:64`, so I can't try to just fix it myself.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260306.f3c25ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34pre20260217_6e725093`
 - nixpkgs: `/nix/store/izg74ygfyrcf8a7f3jbbspznma5fi149-source`

### Notify maintainers

@erikryb

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497618
