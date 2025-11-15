From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tuxguitar
Date: Sat, 15 Nov 2025 22:10:43 +0000
Message-ID: <462058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462058
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Add package to home-manager configuration
2. Try to rebuild the system
3. Fails

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/313806956

### Relevant log output

```console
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
error: Cannot build '/nix/store/2358486n81php761k5pi198rg6nl5ma9-tuxguitar-1.6.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/czpgm0bc2n8nw4vp3qfai62pa42dfnhf-tuxguitar-1.6.6
error: Cannot build '/nix/store/622614pj53w3yba2b4q2m663glyj5h3x-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r90qc6hp14nbaw2vk2frrxcakc7zj4ys-home-manager-path
error: Cannot build '/nix/store/a4z5ca4svd14dd7pj3087zxy06snsvbx-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xq497dh4f723skwvnig9c9ph6hap29x2-home-manager-generation
error: Cannot build '/nix/store/s6zgsr35cf47w82rxw4mb4mpldj1vaz4-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wzq1rnjcc9yzrlllj0400km9fkg3arpl-user-environment
error: Cannot build '/nix/store/8s1pknx5fifv1g4qk24399f27vdg8ip6-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4c14w2vw1b311nfk087p7v9l3dfq8v3a-etc
error: Cannot build '/nix/store/2vy9r73s72wwgxh938shmfmzzxrqzdzf-nixos-system-snowfall-25.11.20251112.c5ae371.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c6qfdwgfdrk3swgfw9nnxpzbd5i8zgs0-nixos-system-snowfall-25.11.20251112.c5ae371
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."snowfall".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`

### Notify maintainers

@ardumont 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462058
