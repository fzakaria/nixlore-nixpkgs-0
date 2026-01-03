From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdmap: missing non-obvious runtime dependencies on GSettings
Date: Sat, 03 Jan 2026 06:12:18 +0000
Message-ID: <476512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476512
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When installing gdmap on a Plasma 6 based DE, it fails with the following.  It appears that there are non-obvious runtime dependencies which would escape the typical detection from build and trivial run and exit failures since all libraries are available but "GSettings" is absent in some way.  This appears to be something specific to the Gnome ecosystem and was assumed.


### Steps to reproduce

I just installed it as a package in home-manager, then invoked it from the terminal.

### Expected behaviour

I'd like to use the utility as described.

### Screenshots

_No response_

### Relevant log output

```console
[anadon@puttimon:~]$ gdmap 

(gdmap:345337): Gtk-CRITICAL **: 01:02:33.470: gtk_window_set_default_icon: assertion 'GDK_IS_PIXBUF (icon)' failed
** Message: 01:02:33.658: No such file or directory

(gdmap:345337): GLib-GIO-ERROR **: 01:02:37.622: No GSettings schemas are installed on the system
Trace/breakpoint trap      (core dumped) gdmap



[anadon@puttimon:~]$ ldd $(which gdmap)
	linux-vdso.so.1 (0x00007f8d4cf95000)
	libcairo.so.2 => /nix/store/733dh2bc55l8khcnkanmz1f99m77xjm0-cairo-1.18.4/lib/libcairo.so.2 (0x00007f8d4ce2b000)
	libgtk-3.so.0 => /nix/store/m0lqcffa9kjbs9zwnh674zq2cxiv5690-gtk+3-3.24.51/lib/libgtk-3.so.0 (0x00007f8d4c600000)
	libgdk-3.so.0 => /nix/store/m0lqcffa9kjbs9zwnh674zq2cxiv5690-gtk+3-3.24.51/lib/libgdk-3.so.0 (0x00007f8d4c4eb000)
	libgdk_pixbuf-2.0.so.0 => /nix/store/5k9nfx38ckb0wkwsgy925ddzdhrvj16s-gdk-pixbuf-2.44.4/lib/libgdk_pixbuf-2.0.so.0 (0x00007f8d4cdfc000)
	libgobject-2.0.so.0 => /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0 (0x00007f8d4cd96000)
	libglib-2.0.so.0 => /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0 (0x00007f8d4c38a000)
	libm.so.6 => /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libm.so.6 (0x00007f8d4c2a2000)
	libxml2.so.16 => /nix/store/y68hvcdj0j31x7hy9qnijswqykp21wvz-libxml2-2.15.1/lib/libxml2.so.16 (0x00007f8d4c15c000)
	libc.so.6 => /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6 (0x00007f8d4be00000)
	libz.so.1 => /nix/store/c2qsgf2832zi4n29gfkqgkjpvmbmxam6-zlib-1.3.1/lib/libz.so.1 (0x00007f8d4cd76000)
	libpng16.so.16 => /nix/store/94dcyz2ssdhr0s2srnafpj49ia6shsn1-libpng-apng-1.6.52/lib/libpng16.so.16 (0x00007f8d4c11f000)
	libfontconfig.so.1 => /nix/store/va64srrrxljdrkh4w7y97gl3rzj6dgj9-fontconfig-2.17.1-lib/lib/libfontconfig.so.1 (0x00007f8d4c0cd000)
	libfreetype.so.6 => /nix/store/cvckjvajk2pdlx7i573fnd7ycrl46f17-freetype-2.13.3/lib/libfreetype.so.6 (0x00007f8d4bd27000)
	libX11.so.6 => /nix/store/ii3ybky5dqjikcrw7vdnh1j76ssy0ycm-libx11-1.8.12/lib/libX11.so.6 (0x00007f8d4bbd7000)
	libXext.so.6 => /nix/store/zshby6nalhw4mvap0rr97hv042808c2k-libxext-1.3.6/lib/libXext.so.6 (0x00007f8d4cd5f000)
	libXrender.so.1 => /nix/store/8xmc6wk01sgy6djqchvwf168vk6sp0qa-libxrender-0.9.12/lib/libXrender.so.1 (0x00007f8d4cd53000)
	libxcb.so.1 => /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb.so.1 (0x00007f8d4c0a1000)
	libxcb-render.so.0 => /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-render.so.0 (0x00007f8d4c091000)
	libxcb-shm.so.0 => /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-shm.so.0 (0x00007f8d4c08c000)
	libpixman-1.so.0 => /nix/store/1cnvyk57f3wqlmbpidz0x2824ip9f8ly-pixman-0.46.4/lib/libpixman-1.so.0 (0x00007f8d4bb1c000)
	libgmodule-2.0.so.0 => /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgmodule-2.0.so.0 (0x00007f8d4c085000)
	libgio-2.0.so.0 => /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgio-2.0.so.0 (0x00007f8d4b800000)
	libpangocairo-1.0.so.0 => /nix/store/7qlq78jh6n35v1xpxyd6c279nbf0r88f-pango-1.57.0/lib/libpangocairo-1.0.so.0 (0x00007f8d4c072000)
	libpango-1.0.so.0 => /nix/store/7qlq78jh6n35v1xpxyd6c279nbf0r88f-pango-1.57.0/lib/libpango-1.0.so.0 (0x00007f8d4baa9000)
	libharfbuzz.so.0 => /nix/store/40b7x2n2yylv79rgnavw3xk7yp9308jx-harfbuzz-12.2.0/lib/libharfbuzz.so.0 (0x00007f8d4b691000)
	libpangoft2-1.0.so.0 => /nix/store/7qlq78jh6n35v1xpxyd6c279nbf0r88f-pango-1.57.0/lib/libpangoft2-1.0.so.0 (0x00007f8d4c055000)
	libfribidi.so.0 => /nix/store/mgwf5a77k0kwq0g7nsbiyzdp16y1s03q-fribidi-1.0.16/lib/libfribidi.so.0 (0x00007f8d4c032000)
	libcairo-gobject.so.2 => /nix/store/733dh2bc55l8khcnkanmz1f99m77xjm0-cairo-1.18.4/lib/libcairo-gobject.so.2 (0x00007f8d4c027000)
	libatk-1.0.so.0 => /nix/store/jgyrwzvdvkkwpsx8ca9y0q3ijpn3r4q4-at-spi2-core-2.58.2/lib/libatk-1.0.so.0 (0x00007f8d4ba7f000)
	libepoxy.so.0 => /nix/store/kzl2j4nxwr6c0f2xbd44zjmgh8kqxr57-libepoxy-1.5.10/lib/libepoxy.so.0 (0x00007f8d4b56e000)
	libXi.so.6 => /nix/store/x1f9a0qsj6a1y5nf178naagm2vbxnazc-libxi-1.8.2/lib/libXi.so.6 (0x00007f8d4c013000)
	libatk-bridge-2.0.so.0 => /nix/store/jgyrwzvdvkkwpsx8ca9y0q3ijpn3r4q4-at-spi2-core-2.58.2/lib/libatk-bridge-2.0.so.0 (0x00007f8d4ba3f000)
	libtinysparql-3.0.so.0 => /nix/store/ivav6zl7zbq09rkwcpja0f05cxgvs7r7-tinysparql-3.10.1/lib/libtinysparql-3.0.so.0 (0x00007f8d4b498000)
	libXfixes.so.3 => /nix/store/2dac9gfiim278y2c6mxrklpzzfka7ra1-libxfixes-6.0.2/lib/libXfixes.so.3 (0x00007f8d4ba37000)
	libxkbcommon.so.0 => /nix/store/91mg839gbvgz1svzlh1jvz0pqvx7ylwh-libxkbcommon-1.11.0/lib/libxkbcommon.so.0 (0x00007f8d4b43d000)
	libwayland-client.so.0 => /nix/store/7m6x6b4ljrkmkbhvbxdcacpraxj49xkj-wayland-1.24.0/lib/libwayland-client.so.0 (0x00007f8d4ba24000)
	libwayland-cursor.so.0 => /nix/store/7m6x6b4ljrkmkbhvbxdcacpraxj49xkj-wayland-1.24.0/lib/libwayland-cursor.so.0 (0x00007f8d4ba1a000)
	libwayland-egl.so.1 => /nix/store/7m6x6b4ljrkmkbhvbxdcacpraxj49xkj-wayland-1.24.0/lib/libwayland-egl.so.1 (0x00007f8d4ba15000)
	libXcursor.so.1 => /nix/store/bb5xxw11ndww7iivcmdpxga9n1da24vg-libxcursor-1.2.3/lib/libXcursor.so.1 (0x00007f8d4ba08000)
	libXdamage.so.1 => /nix/store/9j43jjcnasjv0ggqygxwj36mnfybq9kv-libxdamage-1.1.6/lib/libXdamage.so.1 (0x00007f8d4ba03000)
	libXcomposite.so.1 => /nix/store/4si2kp4pcm9qnclq5z42bcf7kx7jjdgm-libxcomposite-0.4.6/lib/libXcomposite.so.1 (0x00007f8d4b438000)
	libXrandr.so.2 => /nix/store/dyn0y5clf5b556yqwmj4841h43hz75p6-libxrandr-1.5.4/lib/libXrandr.so.2 (0x00007f8d4b42b000)
	libXinerama.so.1 => /nix/store/0r6d7iw0q9wgxxj28zy87n1gjwvk0klp-libxinerama-1.1.5/lib/libXinerama.so.1 (0x00007f8d4b426000)
	libjpeg.so.62 => /nix/store/alddrrr7703gs9lhw7lknzwr51kj4jsl-libjpeg-turbo-3.1.3/lib/libjpeg.so.62 (0x00007f8d4b356000)
	libffi.so.8 => /nix/store/1z031fwbsc8jhmm7i39r6z6m1xn7rbza-libffi-3.5.2/lib/libffi.so.8 (0x00007f8d4b345000)
	libpcre2-8.so.0 => /nix/store/jggxi5a991sx5si6sv47y0l2y1nqlh0g-pcre2-10.46/lib/libpcre2-8.so.0 (0x00007f8d4b297000)
	/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f8d4cf97000)
	libbz2.so.1 => /nix/store/0c22zivvf0yspdvr2960rvmjgiwwi5wm-bzip2-1.0.8/lib/libbz2.so.1 (0x00007f8d4b282000)
	libbrotlidec.so.1 => /nix/store/rj1cvkpc8nijyg7mv90c58s4kkhz3fiq-brotli-1.2.0-lib/lib/libbrotlidec.so.1 (0x00007f8d4b271000)
	libpthread.so.0 => /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libpthread.so.0 (0x00007f8d4b26c000)
	libexpat.so.1 => /nix/store/sr4cnxyzx24ylxygfk7d81hy4791l8gm-expat-2.7.3/lib/libexpat.so.1 (0x00007f8d4b23d000)
	libXau.so.6 => /nix/store/whgxask7xm93jimlqrc2gm3j46p038gi-libxau-1.0.12/lib/libXau.so.6 (0x00007f8d4b237000)
	libXdmcp.so.6 => /nix/store/pm9jydwc6fwdx1fvl51bhxzlklnjvfgx-libxdmcp-1.1.5/lib/libXdmcp.so.6 (0x00007f8d4b22d000)
	libmount.so.1 => /nix/store/xbydf9b2lx6jziwi6z85g0bny5331dim-util-linux-minimal-2.41.2-lib/lib/libmount.so.1 (0x00007f8d4b1b2000)
	libselinux.so.1 => /nix/store/9862zy8hnb7xhygn1dbs9i316ldvbjyx-libselinux-3.8.1/lib/libselinux.so.1 (0x00007f8d4b17c000)
	libthai.so.0 => /nix/store/nscc093y0y3i387xx8203xa59v8pdcd8-libthai-0.1.29/lib/libthai.so.0 (0x00007f8d4b16f000)
	libgraphite2.so.3 => /nix/store/7n6bbv5ll4wpjq1kfbch7b16s74my77y-graphite2-1.3.14/lib/libgraphite2.so.3 (0x00007f8d4b143000)
	libatspi.so.0 => /nix/store/jgyrwzvdvkkwpsx8ca9y0q3ijpn3r4q4-at-spi2-core-2.58.2/lib/libatspi.so.0 (0x00007f8d4b103000)
	libdbus-1.so.3 => /nix/store/cglbp8zpmbyyvb75ghj6v73n418r9n5n-dbus-1.14.10-lib/lib/libdbus-1.so.3 (0x00007f8d4b0aa000)
	libjson-glib-1.0.so.0 => /nix/store/dspxhddqanmikncxh3xmwwrqlif4ycnc-json-glib-1.10.8/lib/libjson-glib-1.0.so.0 (0x00007f8d4b07c000)
	/nix/store/f6zwd0xdld51287as0sv79kbaf2pcayh-sqlite-3.51.1/lib/libsqlite3.so (0x00007f8d4aedf000)
	libbrotlicommon.so.1 => /nix/store/rj1cvkpc8nijyg7mv90c58s4kkhz3fiq-brotli-1.2.0-lib/lib/libbrotlicommon.so.1 (0x00007f8d4aebc000)
	libblkid.so.1 => /nix/store/xbydf9b2lx6jziwi6z85g0bny5331dim-util-linux-minimal-2.41.2-lib/lib/libblkid.so.1 (0x00007f8d4ae59000)
	libdl.so.2 => /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libdl.so.2 (0x00007f8d4ae52000)
	libdatrie.so.1 => /nix/store/p3yk4f0ak41alxijz24y06w6nhp80809-libdatrie-2019-12-20-lib/lib/libdatrie.so.1 (0x00007f8d4ae48000)
	libsystemd.so.0 => /nix/store/bi4k9q380k6f8vxkh927sv1f6slrjjfw-systemd-minimal-258.2/lib/libsystemd.so.0 (0x00007f8d4ac52000)
	libcap.so.2 => /nix/store/mm6518pcn7aggvsqzlag9awqacd88lm9-libcap-2.77-lib/lib/libcap.so.2 (0x00007f8d4ac45000)
```

### Additional context

_No response_

### System metadata

```bash
[anadon@puttimon:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux
copying path '/nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05pre919991.cad22e7d996a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/fqvnc34i48n0slskf1jypagq66dqffyl-nixpkgs/nixpkgs`
```

### Notify maintainers

@bjornfor 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476512
