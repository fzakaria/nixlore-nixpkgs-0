From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] doc: add vapoursynth section
Date: Wed, 07 Oct 2026 07:01:09 +0000
Message-ID: <571200.patch.8e2e390b246d@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/8e2e390b246d45c1d7a687607206e9e7b6001f70
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/nav.json                        |  4 ++
 doc/packages/vapoursynth.section.md | 92 +++++++++++++++++++++++++++++
 doc/redirects.json                  | 12 ++++
 3 files changed, 108 insertions(+)
 create mode 100644 doc/packages/vapoursynth.section.md

diff --git a/doc/nav.json b/doc/nav.json
index c3009b5681fe..2ce97997b346 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -776,6 +776,10 @@
               "id": "urxvt",
               "file": "packages/urxvt.section.md"
             },
+            {
+              "id": "vapoursynth",
+              "file": "packages/vapoursynth.section.md"
+            },
             {
               "id": "vcpkg",
               "file": "packages/vcpkg.section.md"
diff --git a/doc/packages/vapoursynth.section.md b/doc/packages/vapoursynth.section.md
new file mode 100644
index 000000000000..5fc1ccbb9abe
--- /dev/null
+++ b/doc/packages/vapoursynth.section.md
@@ -0,0 +1,92 @@
+# VapourSynth {#sec-vapoursynth}
+
+[VapourSynth](https://www.vapoursynth.com/doc/introduction.html) is a framework for video manipulation.
+
+## Using VapourSynth {#sec-vapoursynth-use}
+
+In Nixpkgs, VapourSynth is provided by the package `python3Packages.vapoursynth`.
+This package contains the `vapoursynth` Python module as well as the `vspipe` command.
+Additionally, the `vapoursynth-editor` package provides the VapourSynth editor, which allows to edit a script and preview the resulting video.
+
+For a simple test, we create a `test.vpy` script containing
+
+```
+import vapoursynth
+print(vapoursynth.core)
+print("it works!")
+```
+
+and then run
+
+```shellSession
+$ nix-shell -p python3Packages.vapoursynth
+[nix-shell:~] vspipe --info test.vpy
+VapourSynth Video Processing Library
+Copyright (c) 2012-2026 Fredrik Mellbin
+  Core R82
+  API R4.3
+  Options: -
+  Number of Threads: 12
+  Max Cache Size: 15697
+
+it works!
+
+```
+
+
+## Using VapourSynth plugins {#sec-vapoursynth-plugins}
+
+Some VapourSynth functionality -- including loading a video from file and most filters -- is actually provided by external plugins.
+Since version R74, plugins are distributed as Python packages providing one or more native shared libraries.
+VapourSynth discovers them through the standard Python modules search logic and loads them automatically.
+
+In Nixpkgs, a Python environment including VapourSynth and some plugins can be created using the `python3.withPackages` helper function.
+For example, using the BestSource plugin to source a video, we create
+a script that flips frames horizontally:
+
+```python
+from vapoursynth import core
+clip = core.bs.VideoSource(source='example.mkv')  # provided by BestSource
+clip = core.std.FlipHorizontal(clip)
+clip.set_output()
+```
+
+To add the plugin to the shell environment and run the script:
+
+```shellSession
+$ nix-shell -p ffmpeg 'python3.withPackages (p: [ p.vapoursynth p.vapoursynth-bestsource ])'
+[nix-shell:~] vspipe -c y4m flip.vpy - | ffmpeg -i - flipped.mkv
+```
+
+
+## VapourSynth integration {#sec-vapoursynth-integration}
+
+Some programs integrate VapourSynth for real-time video manipulation.
+
+For example, the mpv player supports using VapourSynth for [video filters](https://mpv.io/manual/stable/#video-filters).
+mpv can be built with VapourSynth support using the following [overlay](#chap-overlays):
+
+```nix
+self: super: {
+  mpv-unwrapped = super.mpv-unwrapped.override {
+    vapoursynthSupport = true;
+  };
+}
+```
+
+To use VapourSynth plugins in mpv video filters, mpv itself needs to be added to the environment as if it were a Python package. For example:
+
+```nix
+pkgs.python3.withPackages (p: [
+  p.vapoursynth
+  p.vapoursynth-bestsource
+  p.vapoursynth-mvtools
+  pkgs.mpv
+])
+```
+
+::: {.note}
+In this way, the `mpv` binary will be automatically wrapped so that the Python interpreter embedded within it will be able to discover the VapourSynth plugins.
+:::
+
+This also applies to adding VapourSynth plugins to other programs like av1an and VapourSynth editor.
diff --git a/doc/redirects.json b/doc/redirects.json
index 84a24e4d9aae..69a7371a2148 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -939,6 +939,9 @@
   "sec-treefmt-options-reference": [
     "index.html#sec-treefmt-options-reference"
   ],
+  "sec-vapoursynth-integration": [
+    "index.html#sec-vapoursynth-integration"
+  ],
   "ssec-buildEnv-collisions": [
     "index.html#ssec-buildEnv-collisions"
   ],
@@ -5061,6 +5064,15 @@
   "sec-urxvt-pkg": [
     "index.html#sec-urxvt-pkg"
   ],
+  "sec-vapoursynth": [
+    "index.html#sec-vapoursynth"
+  ],
+  "sec-vapoursynth-use": [
+    "index.html#sec-vapoursynth-use"
+  ],
+  "sec-vapoursynth-plugins": [
+    "index.html#sec-vapoursynth-plugins"
+  ],
   "sec-vcpkg": [
     "index.html#sec-vcpkg"
   ],
