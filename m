From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swt
Date: Fri, 07 Nov 2025 01:17:38 +0000
Message-ID: <459322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459322
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

git checkout staging-next
nix build .#swt
@doronbehar 

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nix build .#swt            
error: Cannot build '/nix/store/jjnmm5pw28f6ldm3ln75pvnh4rs094jp-swt-4.34.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ris1xirxwyk7c1rnr7q1cdyrijb2l9vs-swt-4.34
       Last 25 log lines:
       >  1541 |         rc = (jint)gdk_pixbuf_animation_iter_get_delay_time((GdkPixbufAnimationIter *)arg0);
       >       |         ^~
       > /nix/store/qpdga8b7a1in9l0lw90s1vmh5q0qnpaf-gdk-pixbuf-2.44.3-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf-animation.h:104:25: note: declared here
       >   104 | int                     gdk_pixbuf_animation_iter_get_delay_time             (GdkPixbufAnimationIter *iter);
       >       |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > os.c: In function 'Java_org_eclipse_swt_internal_gtk_GDK_gdk_1pixbuf_1animation_1iter_1get_1pixbuf':
       > os.c:1553:9: error: 'gdk_pixbuf_animation_iter_get_pixbuf' is deprecated [-Werror=deprecated-declarations]
       >  1553 |         rc = (jlong)gdk_pixbuf_animation_iter_get_pixbuf((GdkPixbufAnimationIter *)arg0);
       >       |         ^~
       > /nix/store/qpdga8b7a1in9l0lw90s1vmh5q0qnpaf-gdk-pixbuf-2.44.3-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf-animation.h:106:25: note: declared here
       >   106 | GdkPixbuf              *gdk_pixbuf_animation_iter_get_pixbuf                 (GdkPixbufAnimationIter *iter);
       >       |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > os.c: In function 'Java_org_eclipse_swt_internal_gtk_GDK_gdk_1pixbuf_1loader_1get_1animation':
       > os.c:1759:9: error: 'gdk_pixbuf_loader_get_animation' is deprecated [-Werror=deprecated-declarations]
       >  1759 |         rc = (jlong)gdk_pixbuf_loader_get_animation((GdkPixbufLoader *)arg0);
       >       |         ^~
       > In file included from /nix/store/qpdga8b7a1in9l0lw90s1vmh5q0qnpaf-gdk-pixbuf-2.44.3-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf.h:39:
       > /nix/store/qpdga8b7a1in9l0lw90s1vmh5q0qnpaf-gdk-pixbuf-2.44.3-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf-loader.h:102:22: note: declared here
       >   102 | GdkPixbufAnimation * gdk_pixbuf_loader_get_animation (GdkPixbufLoader *loader);
       >       |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > cc1: all warnings being treated as errors
       > make[1]: *** [make_linux.mak:144: os.o] Error 1
       > make[1]: Leaving directory '/build/source/library'
       > *** GTK3 Build failed, aborting further actions..
       > make: *** [makefile:16: gtk3] Error 2
       For full logs, run:
         nix log /nix/store/jjnmm5pw28f6ldm3ln75pvnh4rs094jp-swt-4.34.drv
```

### Additional context

swt is being modified in this pr https://github.com/NixOS/nixpkgs/pull/458083
### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251106.f7213c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/1rqn7pcwhk0dqaydd0a024y3gclxp7zg-source`



### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/459322
