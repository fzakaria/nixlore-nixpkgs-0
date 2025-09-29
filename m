From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.mlx: build failure when Python framework is installed
Date: Mon, 29 Sep 2025 19:32:05 +0000
Message-ID: <447280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447280
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Build fails on a machine with Python framework installed in global path. I cannot reproduce it on another machine where the framework files are not installed. This probably indicates ordering issue (impure SDK is preferred by cmake).

### Steps to reproduce

1. Install Python framework.
2. `nix build python313Packages.mlx`

### Expected behaviour

Build succeeds.

### Screenshots

_No response_

### Relevant log output
```console
[...]
-- Building Python bindings.
-- Found Python: /Library/Frameworks/Python.framework/Versions/3.10/bin/python3.10 (found suitable version "3.10.2", minimum required i
s "3.8") found components: Interpreter Development.Module
[...]
In file included from In file included from In file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2
/lib/python3.13/site-packages/nanobind/src/nb_ft.cpp/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.1
3/site-packages/nanobind/src/trampoline.cpp:10:
In file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/src/i
mplicit.cpp/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind
/trampoline.h::1013:
In file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/inclu
de/nanobind/trampoline.h:13:
In file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/inclu
de/nanobind/nanobind.h:In file included from 41:/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/si
te-packages/nanobind/src/common.cpp:
:
In file included from In file included from :/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-
packages/nanobind/src/error.cpp10In file included from :1:
10/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/src/nb_type.cppIn file in
cluded from :
:
In file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/src/n
b_static_property.cppIn file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-pa
ckages/nanobind/src/nb_func.cpp/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanob
ind/include/nanobind/nanobind.h::1041:
In file included from :
/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nb_python.
h:In file included from 21:10: :10:In file included from :
1/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nanobind.
hIn file included from :
In file included from :In file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-
packages/nanobind/include/nanobind/nanobind.h/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-
packages/nanobind/src/nb_internals.h/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/
nanobind/include/nanobind/nanobind.h41/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-package
s/nanobind/src/nb_internals.h:::In file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3
.13/site-packages/nanobind/src/nb_enum.cpp14:fatal error: :
1:
41/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nb_pytho
n.h:
:4121:
:/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nb_python
.h:21:1010: /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/src/nb_internal
s.h:14::
14In file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/inc
lude/nanobind/nanobind.hIn file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site
-packages/nanobind/src/nb_ndarray.cpp:::
:/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/src/nb_internals.cpp 41In 
file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/
nanobind/nb_python.h1:
:
fatal error: In file included from :
/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/ndarray.h:
In file included from In file included from /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-p
ackages/nanobind/include/nanobind/nb_python.h:/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site
-packages/nanobind/include/nanobind/nanobind.h'Python.h' file not found:16/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobi
nd-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nb_python.hfatal error: 41/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-p
ython3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/src/nb_internals.h::21:
14:::
21/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nanobind
.h:
10::
In file included from In file included from 10/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site
-packages/nanobind/include/nanobind/nanobind.h::41:
10'Python.h' file not found:/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind
/include/nanobind/nanobind.h41:
:
:In file included from  :   21:'Python.h' file not found 
/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nanobind.h
:41:
41   /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nb_py
thon.h:
/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nb_python.
h21: | 21/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/n
b_python.h#includ
21/nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/nanobind/nb_pytho
n.h10fatal error: /nix/store/xw4rimdghvm5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/include/n
anobind/nb_python.h: | :#ifatal error:    ne:21::c  :21l'Python.h' file not found10:u:10d
10e <fatal error: Pyt<Python.h'Python.h' file not found> 21:::  :'Python.h' file not found21:

10fatal error: 10   ::21       | 21ho#fatal error: 21ni .'Python.h' file not foundnh>c 
fatal error: 21      
 | |       'Python.h' file not foundfatal error: #i|          ^~~~~~~~~~nl | 
 | cu#
l         ^~~~~~~~~~diud   

fatal error:    ee21#n'Python.h' file not foundc21  'Python.h' file not found
 | #iin   c | n21l
'Python.h' file not foundcll<<#uPPudyyed
u | de# i<nP   ie t yh<oP   n.ht>ntcy21 | h#hoc<ni.h>21l
o
P      uy| ndtlu      n | .de ec lt<P#| hu<y         ^~~~~~~~~~
h         ^~~~~~~~~~
iPoydnte. h><hPh
ot      n>
      o| nh| o         ^~~~~~~~~~.
n.h>y
t      | n         ^~~~~~~~~~c
.h>
h      o| n         ^~~~~~~~~~
lude <Python.h>
         ^~~~~~~~~~      | 
         ^~~~~~~~~~
h>
      | .h         ^~~~~~~~~~>

      |          ^~~~~~~~~~
[ 15%] Linking C static library libgguflib.a
1 error generated.
make[2]: *** [python/src/CMakeFiles/nanobind-static.dir/build.make:163: python/src/CMakeFiles/nanobind-static.dir/nix/store/xw4rimdghvm
5q0i70lww49kinj774c99-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/src/nb_ft.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[...]
```
### Additional context

_No response_

### System metadata
``` 
- system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/ihrachyshka/.config/nix/nix.conf:/Users/ihrachyshka/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ihrachyshka/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/rdqwddzzwrlfzqz65bgjaylrdcin9yw9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/lqh77v3g5x9ais0wxagnibrw3sjw2019-source`
 ```
### Notify maintainers

@viraptor @Gabriella439 @cameronyule

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447280
