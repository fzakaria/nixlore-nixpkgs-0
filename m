From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-wifi-hotspot
Date: Fri, 02 Jan 2026 07:20:24 +0000
Message-ID: <476152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476152
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A linux-wifi-hotspot`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/316610844

### Relevant log output

```console
gcc -c -o ../build/ui.o ui/ui.c `pkg-config --cflags gtk+-3.0`
ui/ui.c: In function 'stopHp':
ui/ui.c:140:37: error: passing argument 2 of 'g_thread_new' from incompatible pointer type [-Wincompatible-pointer-types]
  140 |         g_thread_new("init_running",init_running_info,NULL);
      |                                     ^~~~~~~~~~~~~~~~~
      |                                     |
      |                                     void * (*)(void)
In file included from /nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/gasyncqueue.h:34,
                 from /nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib.h:34,
                 from /nix/store/fh39ai11kl06jijkj2xjcgka8slkf7q8-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdkconfig.h:8,
                 from /nix/store/fh39ai11kl06jijkj2xjcgka8slkf7q8-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdk.h:30,
                 from /nix/store/fh39ai11kl06jijkj2xjcgka8slkf7q8-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from ui/ui.c:33:
/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/gthread.h:152:66: note: expected 'GThreadFunc' {aka 'void * (*)(void *)'} but argument is of type 'void * (*)(void)'
  152 |                                                  GThreadFunc     func,
      |                                                  ~~~~~~~~~~~~~~~~^~~~
In file included from ui/ui.c:39:
ui/ui.h:51:7: note: 'init_running_info' declared here
   51 | void* init_running_info();
      |       ^~~~~~~~~~~~~~~~~
/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/gthread.h:49:20: note: 'GThreadFunc' declared here
   49 | typedef gpointer (*GThreadFunc) (gpointer data);
      |                    ^~~~~~~~~~~
ui/ui.c: In function 'on_stop_hp_clicked':
ui/ui.c:168:28: error: passing argument 2 of 'g_thread_new' from incompatible pointer type [-Wincompatible-pointer-types]
  168 |     g_thread_new("shell2", stopHp, NULL);
      |                            ^~~~~~
      |                            |
      |                            void * (*)(void)
/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/gthread.h:152:66: note: expected 'GThreadFunc' {aka 'void * (*)(void *)'} but argument is of type 'void * (*)(void)'
  152 |                                                  GThreadFunc     func,
      |                                                  ~~~~~~~~~~~~~~~~^~~~
ui/ui.c:134:14: note: 'stopHp' declared here
  134 | static void *stopHp() {
      |              ^~~~~~
/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/gthread.h:49:20: note: 'GThreadFunc' declared here
   49 | typedef gpointer (*GThreadFunc) (gpointer data);
      |                    ^~~~~~~~~~~
ui/ui.c: In function 'initUi':
ui/ui.c:489:33: error: passing argument 2 of 'g_thread_new' from incompatible pointer type [-Wincompatible-pointer-types]
  489 |     g_thread_new("init_running",init_running_info,NULL);
      |                                 ^~~~~~~~~~~~~~~~~
      |                                 |
      |                                 void * (*)(void)
/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/gthread.h:152:66: note: expected 'GThreadFunc' {aka 'void * (*)(void *)'} but argument is of type 'void * (*)(void)'
  152 |                                                  GThreadFunc     func,
      |                                                  ~~~~~~~~~~~~~~~~^~~~
ui/ui.h:51:7: note: 'init_running_info' declared here
   51 | void* init_running_info();
      |       ^~~~~~~~~~~~~~~~~
/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/gthread.h:49:20: note: 'GThreadFunc' declared here
   49 | typedef gpointer (*GThreadFunc) (gpointer data);
      |                    ^~~~~~~~~~~
make[2]: *** [Makefile:35: ../build/ui.o] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:32: resources.c] Error 2
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:5: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`


### Notify maintainers

@johnrtitor @onny

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476152
