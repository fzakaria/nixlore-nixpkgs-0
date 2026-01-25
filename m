From: "mhermier" <mhermier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst_all_1.gstreamer: Package does not expose modules
Date: Sun, 25 Jan 2026 19:34:05 +0000
Message-ID: <483735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483735
X-GitHub-Login: mhermier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

If, we try to do:

> gst-typefind-1.0 ./test.wav
> **
> gst-typefind-1.0:ERROR:../tools/gst-typefind.c:77:typefind_file: assertion failed: (GST_IS_ELEMENT (source))
> Bail out! gst-typefind-1.0:ERROR:../tools/gst-typefind.c:77:typefind_file: assertion failed: (GST_IS_ELEMENT (source))
> Aborted                    (core dumped)gst-typefind-1.0 ./test.wav

I highly suspect it is due to machinery to allow to enumerate the gstreamer plugins, via an enumeration in  /run/current-system/sw/lib/.
The gstreamer (lib) package has lib/gstreamer-1.0/libgstcoreelements.so and  lib/gstreamer-1.0/libgstcoretracers.so in particular, but are not exposed in  /run/current-system/sw/lib/ like the other gst-plugin-* packages.

### Steps to reproduce

Try to invoke:

> gst-typefind-1.0 some_sound_file

or

> for m in filesrc typefind fakesink; do gst-inspect-1.0 $m; done
> No such element or plugin 'filesrc'
> No such element or plugin 'typefind'
> No such element or plugin 'fakesink'

### Expected behaviour

It should find the type of the given file, and list the modules details

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Originally I discovered it, trying to debug some invocation of the 'playbin' element. It lead me to clean the gstreamer cache.
The invocation of gst-inspect-1.0 was crashing when I started the investigation, but now it runs quite smoothly, but there are still some issues like:

> $ gst-inspect-1.0 playbin3
>
>  (gst-inspect-1.0:62140): GLib-GObject-CRITICAL **: 20:16:55.401: g_object_get: assertion 'G_IS_OBJECT (object)' failed
>
> (gst-inspect-1.0:62140): GLib-GObject-CRITICAL **: 20:16:55.401: g_object_set: assertion 'G_IS_OBJECT (object)' failed
>
> (gst-inspect-1.0:62140): GStreamer-CRITICAL **: 20:16:55.401: gst_bin_add: assertion 'GST_IS_ELEMENT (element)' failed
> Factory Details:
>   Rank                     none (0)
>   Long-name                Player Bin 3
>   Klass                    Generic/Bin/Player
>   Description              Autoplug and play media from an uri
>   Author                   Wim Taymans <wim.taymans@gmail.com>
>   Documentation            https://gstreamer.freedesktop.org/documentation/playback/playbin3.html
> ...

The selected modules in the reproduce step are taken from:

https://github.com/GStreamer/gstreamer/blob/2849c985bd24037d3601c2028233538e1115f40b/subprojects/gstreamer/tools/gst-typefind.c#L76-L81

Which make me believe I'm on the right track

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.4506.078d69f03934`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/szmqghdws97jkwl4sszqwpfp03bcmya6-nixos-25.11/nixos`

### Notify maintainers

@ttuegel @matthewbauer

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483735
