From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mypaint
Date: Fri, 11 Dec 2026 07:32:44 +0000
Message-ID: <600652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600652
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

(This issue has already been fixed in git, thanks to https://github.com/NixOS/nixpkgs/pull/600311 and https://github.com/NixOS/nixpkgs/pull/600541, but not hit the channels yet. It's for issue/regression tracking purposes only.)
```
$ cd nixpkgs
$ git checkout nixos-26.11
$ git pull
$ git rev-parse HEAD
4d32be5ef474bfdd57d7074c70e61e1f029b62af
$ nix-build -A mypaint
[...]
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/h77xf53yhhibfiiaic20gl47na4lv4xh-python3.14-numpy-2.5.4/lib/python3.14/site-packages/numpy/_core/include -I/nix/store/hh3xk368kwwy9h3ykbdy9vh6ij2kb64z-libmypaint-1.6.1-dev/include/libmypaint -I/nix/store/c5ws53z7246ykrf5djn2xcgiazljzkzb-json-c-0.19-dev/include -I/nix/store/c5ws53z7246ykrf5djn2xcgiazljzkzb-json-c-0.19-dev/include/json-c -I/nix/store/zmn26f53mcqvrfdwyxxd0in4mrxbsi0j-glib-2.90.1-dev/include -I/nix/store/zmn26f53mcqvrfdwyxxd0in4mrxbsi0j-glib-2.90.1-dev/include/glib-2.0 -I/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/glib-2.0/include -I/nix/store/5vn1z45xjp6flsaps4lin0sagl8w5rfl-zlib-1.4-dev/include -I/nix/store/z3f4incyq92j24dkflh2mjk5m4my0xqs-gdk-pixbuf-2.44.8-dev/include/gdk-pixbuf-2.0 -I/nix/store/ngxwp1khjf5b0vdkjqcph9brz9vbfyiz-libpng-apng-1.6.59-dev/include/libpng16 -I/nix/store/27sxzpfx0sd6wap02p88mval3gxsw0fd-cairo-1.18.6-dev/include/cairo -I/nix/store/rsxvwpwwxxhip6q3iinn8lsm95a2gakr-freetype-2.14.3-dev/include/freetype2 -I/nix/store/rsxvwpwwxxhip6q3iinn8lsm95a2gakr-freetype-2.14.3-dev/include -I/nix/store/ylnrrs3gg58p1b53023r1li2g99cl4pr-gtk+3-3.24.52-dev/include/gtk-3.0 -I/nix/store/4b32s17fz7cns1savgnglrzdyqszkf2x-at-spi2-core-2.62.1-dev/include/atk-1.0 -I/nix/store/czvmizvjnzf9fkpbr1k76z883zqczcpf-pango-1.58.2-dev/include/pango-1.0 -I/nix/store/csj1ninrv2m10k5lnr3i5889cp4gch6q-harfbuzz-14.5.1-dev/include/harfbuzz -I/nix/store/v1rh1v05v3wd1ycqdzh5kbf238rbp7ks-lcms2-2.19.1-dev/include -I/nix/store/0a0pyjcd9bascnzhn0mx2dbcpz16r8wz-python3.14-pygobject-3.58.1-dev/include/pygobject-3.0 -I/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/include/python3.14 -c lib/gdkpixbuf2numpy.cpp -o build/temp.linux-x86_64-cpython-314/lib/gdkpixbuf2numpy.o --std=c++11 -Wall -Wno-sign-compare -Wno-write-strings -D_POSIX_C_SOURCE=200809L -DNO_TESTS -g -DMYPAINT_BRUSHES_DIR=\\\"/nix/store/7srwwlq1zc5mgqh6xv8yzpmjjxlz9m8k-mypaint-brushes-2.0.2/share/mypaint-data/2.0/brushes\\\" -fopenmp -O3
<command-line>: warning: missing terminating " character
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/h77xf53yhhibfiiaic20gl47na4lv4xh-python3.14-numpy-2.5.4/lib/python3.14/site-packages/numpy/_core/include -I/nix/store/hh3xk368kwwy9h3ykbdy9vh6ij2kb64z-libmypaint-1.6.1-dev/include/libmypaint -I/nix/store/c5ws53z7246ykrf5djn2xcgiazljzkzb-json-c-0.19-dev/include -I/nix/store/c5ws53z7246ykrf5djn2xcgiazljzkzb-json-c-0.19-dev/include/json-c -I/nix/store/zmn26f53mcqvrfdwyxxd0in4mrxbsi0j-glib-2.90.1-dev/include -I/nix/store/zmn26f53mcqvrfdwyxxd0in4mrxbsi0j-glib-2.90.1-dev/include/glib-2.0 -I/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/glib-2.0/include -I/nix/store/5vn1z45xjp6flsaps4lin0sagl8w5rfl-zlib-1.4-dev/include -I/nix/store/z3f4incyq92j24dkflh2mjk5m4my0xqs-gdk-pixbuf-2.44.8-dev/include/gdk-pixbuf-2.0 -I/nix/store/ngxwp1khjf5b0vdkjqcph9brz9vbfyiz-libpng-apng-1.6.59-dev/include/libpng16 -I/nix/store/27sxzpfx0sd6wap02p88mval3gxsw0fd-cairo-1.18.6-dev/include/cairo -I/nix/store/rsxvwpwwxxhip6q3iinn8lsm95a2gakr-freetype-2.14.3-dev/include/freetype2 -I/nix/store/rsxvwpwwxxhip6q3iinn8lsm95a2gakr-freetype-2.14.3-dev/include -I/nix/store/ylnrrs3gg58p1b53023r1li2g99cl4pr-gtk+3-3.24.52-dev/include/gtk-3.0 -I/nix/store/4b32s17fz7cns1savgnglrzdyqszkf2x-at-spi2-core-2.62.1-dev/include/atk-1.0 -I/nix/store/czvmizvjnzf9fkpbr1k76z883zqczcpf-pango-1.58.2-dev/include/pango-1.0 -I/nix/store/csj1ninrv2m10k5lnr3i5889cp4gch6q-harfbuzz-14.5.1-dev/include/harfbuzz -I/nix/store/v1rh1v05v3wd1ycqdzh5kbf238rbp7ks-lcms2-2.19.1-dev/include -I/nix/store/0a0pyjcd9bascnzhn0mx2dbcpz16r8wz-python3.14-pygobject-3.58.1-dev/include/pygobject-3.0 -I/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/include/python3.14 -c lib/mypaintlib_wrap.cpp -o build/temp.linux-x86_64-cpython-314/lib/mypaintlib_wrap.o --std=c++11 -Wall -Wno-sign-compare -Wno-write-strings -D_POSIX_C_SOURCE=200809L -DNO_TESTS -g -DMYPAINT_BRUSHES_DIR=\\\"/nix/store/7srwwlq1zc5mgqh6xv8yzpmjjxlz9m8k-mypaint-brushes-2.0.2/share/mypaint-data/2.0/brushes\\\" -fopenmp -O3
<command-line>: warning: missing terminating " character
In file included from lib/mypaintlib.hpp:18,
                 from lib/mypaintlib_wrap.cpp:3402:
lib/tiledsurface.hpp: In function ‘PyObject* get_module(char*)’:
lib/tiledsurface.hpp:134:23: error: ‘PyString_FromString’ was not declared in this scope; did you mean ‘PyLong_FromString’?
  134 |     PyObject *pName = PyString_FromString(name);
      |                       ^~~~~~~~~~~~~~~~~~~
      |                       PyLong_FromString
error: command '/nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0/bin/g++' failed with exit code 1


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/354549347

### Relevant log output

```console
lib/tiledsurface.hpp:134:23: error: ‘PyString_FromString’ was not declared in this scope; did you mean ‘PyLong_FromString’?
  134 |     PyObject *pName = PyString_FromString(name);
      |                       ^~~~~~~~~~~~~~~~~~~
      |                       PyLong_FromString
```

### Additional context

_No response_

### System metadata

NixOS 26.11 (and unstable).

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600652
