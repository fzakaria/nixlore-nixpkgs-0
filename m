From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: broken after staging-next 2025-11-02 merge
Date: Sat, 15 Nov 2025 11:47:37 +0000
Message-ID: <461890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461890
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After de21549a840be528ef4763dd7dca2006caf9c11f (#457894), no variant of Wine seems to work anymore. I tried to find an existing issue report, but I didn't see anything, sorry if I missed it. The exact failure mode seems to vary a bit, but it seems like Wine will generally not be able to load some UNIX libraries anymore, spilling out errors like this:

```
Wine cannot find the FreeType font library.  To enable Wine to
use TrueType fonts please install a version of FreeType greater than
or equal to 2.0.5.
...
```

### Steps to reproduce

1. `nix run github:NixOS/nixpkgs/de21549a840b#wine winecfg`

### Expected behaviour

Winecfg should load.

### Screenshots

N/A

### Relevant log output

```console
Wine cannot find the FreeType font library.  To enable Wine to
use TrueType fonts please install a version of FreeType greater than
or equal to 2.0.5.
http://www.freetype.org
Wine cannot find the FreeType font library.  To enable Wine to
use TrueType fonts please install a version of FreeType greater than
or equal to 2.0.5.
http://www.freetype.org
Wine cannot find the FreeType font library.  To enable Wine to
use TrueType fonts please install a version of FreeType greater than
or equal to 2.0.5.
http://www.freetype.org
Wine cannot find the FreeType font library.  To enable Wine to
use TrueType fonts please install a version of FreeType greater than
or equal to 2.0.5.
http://www.freetype.org
Wine cannot find the FreeType font library.  To enable Wine to
use TrueType fonts please install a version of FreeType greater than
or equal to 2.0.5.
http://www.freetype.org
0078:err:vulkan:vulkan_init_once Failed to load libvulkan.so.1
0078:err:ole:start_rpcss Failed to open RpcSs service
```

### Additional context

Problem persists with a fresh Wine prefix. Haven't really gotten any leads as to what might be going on, but I guess it's most likely the actual build is broken and not the runtime components. Still, here's a closure diff:

```console
$ nix store diff-closures /nix/store/hzjw3v88p6krfgqalgfsd3v4m4mz6gd7-wine-10.0 /nix/store/gq09fzjpqpq1chgll5if7f8fv27dc7jz-wine-10.0
appstream: 1.0.4 → ∅, -5686.5 KiB
at-spi2-core: 2.56.2 → 2.58.0, +28.7 KiB
c-ares: ∅ → 1.34.5, +313.4 KiB
elfutils: 0.193 → 0.194, -39.7 KiB
ffmpeg-headless: 7.1.1 → 8.0, +825.5 KiB
fftw-double: ∅ → 3.3.10, +1122.8 KiB
fluidsynth: 2.4.8 → 2.5.0, +252.1 KiB
gdk-pixbuf: 2.42.12 → 2.44.3, +19.0 KiB
glib: 2.84.4 → 2.86.1, +144.6 KiB
glibmm: -42.2 KiB
glu: 9.0.3 → ∅, -1471.1 KiB
gobject-introspection: 1.84.0 → 1.86.0
gsettings-desktop-schemas: 48.0 → 49.0, +308.6 KiB
gst-plugins-bad: -37.0 KiB
gstreamer: -16.4 KiB
gtk+3: 3.24.49 → 3.24.51, -589.2 KiB
gtk4: 4.18.6 → ∅, -30303.4 KiB
jansson: 2.14.1 → ∅, -148.2 KiB
kexec-tools: 2.0.31 → 2.0.32
libadwaita: 1.7.6 → ∅, -3310.3 KiB
libarchive: 3.8.1 → 3.8.2
libbsd: 0.12.2 → ∅, -102.7 KiB
libcamera: -159.0 KiB
libdecor: 0.2.3 → ∅, -187.8 KiB
libdrm: 2.4.126 → 2.4.127, -1033.6 KiB
libmd: 1.1.0 → ∅, -128.1 KiB
librsvg: 2.61.1 → 2.61.2, -115.8 KiB
libunistring: 1.4 → 1.4.1
liburing: 2.12 → ∅, -104.8 KiB
libxkbcommon: -395.2 KiB
libxml2: 2.15.0 → 2.15.1
libxmlb: 0.3.24 → ∅, -253.0 KiB
libxscrnsaver: 1.2.5 → ∅, -31.9 KiB
libxxf86vm: 1.1.6 → ∅, -39.5 KiB
mesa-libgbm: 25.1.0 → ∅, -57.0 KiB
openapv: ∅ → 0.2.0.4, +668.3 KiB
opencl-headers: 2025.07.22 → ∅, -402.2 KiB
openjpeg: 2.5.2 → 2.5.4, +13.0 KiB
p11-kit: 0.25.9 → 0.25.10
pango: 1.56.4 → 1.57.0
publicsuffix-list: 0-unstable-2025-08-28 → 0-unstable-2025-10-08
python3: 3.13.8 → 3.13.9
python3.13-dnspython: 2.8.0 → ∅, -3888.7 KiB
python3.13-markdown: 3.9.0 → ∅, -1073.8 KiB
samba: 4.22.5 → ∅, -92449.4 KiB
sdl2-compat: 2.32.56 → ∅, -854.2 KiB
sdl3: 3.2.24 → ∅, -4146.7 KiB
spandsp: +11285.4 KiB
systemd: 258 → 258.1, +21.9 KiB
systemd-minimal: 258 → 258.1, -625.5 KiB
systemd-minimal-libs: 258 → 258.1
talloc: 2.4.3 → ∅, -306.6 KiB
tdb: 1.4.14 → ∅, -272.4 KiB
tevent: 0.17.1 → ∅, -250.1 KiB
tinysparql: 3.9.2 → 3.10.1, +14.8 KiB
unbound: 1.24.0 → 1.24.1
unixODBC: 2.3.12 → ∅, -1203.1 KiB
v4l-utils: 1.30.1 → 1.32.0
wayland: -460.7 KiB
wayland-scanner: 1.24.0 → ∅, -151.1 KiB
webrtc-audio-processing: -173.1 KiB
wine: -156.0 KiB
xorgproto: 2024.1 → ∅, -1661.5 KiB
zenity: 4.1.90 → ∅, -9022.0 KiB
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/461890
