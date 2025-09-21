From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: use makeBinaryWrapper to wrap mpv executable
Date: Sun, 21 Sep 2025 18:11:16 +0000
Message-ID: <444931.c3316164937@nixpkgs.nixlore.dev>
In-Reply-To: <444931@nixpkgs.nixlore.dev>
References: <444931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444931#issuecomment-3316164937
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444931`
Commit: `6a75458a27d5f25b095efd54681042dafeec9b40`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- jellyfin-media-player

  :x: 2 packages failed to build:

- previewqt
- ytui-music

  :white_check_mark: 41 packages built:

- ani-cli
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gonic
- gophertube
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- jellyfin-tui
- jellytui
- mov-cli
- mov-cli.dist
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- ostui
- pipe-viewer
- pipe-viewer.devdoc
- python312Packages.mpv
- python312Packages.mpv.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- radio-cli
- somafm-cli
- subtitleedit
- supersonic
- termusic
- tomato-c
- wtwitch
- youtube-tui
- ytfzf

---

Error logs: `aarch64-darwin`

previewqt
<pre>-- Found OpenGL: /nix/store/rhlyld20zdzdi5wghb4b12gw52s9whr9-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/hg4g8vp9l581glzdg38544ynisy6mqh6-vulkan-headers-1.4.321.0/include
-- Found Cups: /nix/store/kbq0liixw7m2zwq26sdav41m4blaxdwy-cups-2.4.12-lib/lib/libcups.dylib (found version &quot;2.4.12&quot;)
-- Found ImageMagick: /nix/store/8dji84x7jv7qhcvn8l740ms6calxwmv8-imagemagick-7.1.2-3/lib/libMagick++-7.Q16HDRI.dylib
-- Found PkgConfig: /nix/store/yc7mj2h6kh2cm4h61v57c5qmycaq4x2z-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for module &#x27;libraw&#x27;
--   Found libraw, version 0.21.4
-- Checking for module &#x27;libraw_r&#x27;
--   Found libraw_r, version 0.21.4
-- Found LibRaw: /nix/store/rqr2kih9ffkkbv4df0i8468vq9645299-libraw-0.21.4-lib/lib/libraw.dylib (found version &quot;0.21.4&quot;)
CMake Error at /nix/store/qvv2ddin29xa8fqmsv567b6xlnhbvpv0-cmake-3.31.7/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
  Could NOT find DevIL (missing: IL_LIBRARIES ILU_LIBRARIES IL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/qvv2ddin29xa8fqmsv567b6xlnhbvpv0-cmake-3.31.7/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/qvv2ddin29xa8fqmsv567b6xlnhbvpv0-cmake-3.31.7/share/cmake-3.31/Modules/FindDevIL.cmake:100 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  CMakeLists.txt:278 (find_package)

-- Configuring incomplete, errors occurred!</pre>

ytui-music
<pre>219 |                     playlist_state = &amp;mut (&amp;mut (*state_ptr)).playlistbar.1;
    |                                           +++++             +

error: implicit autoref creates a reference to the dereference of a raw pointer
   --&gt; front-end/src/ui/mod.rs:220:41
    |
220 |                     artist_state = &amp;mut (*state_ptr).artistbar.1;
    |                                         ^^---------^^^^^^^^^^^
    |                                           |
    |                                           this raw pointer has type `*mut std::sync::MutexGuard&lt;&#x27;_, State&lt;&#x27;_&gt;&gt;`
    |
    = note: creating a reference requires the pointer target to be valid and imposes aliasing requirements
    = note: references are created through calls to explicit `Deref(Mut)::deref(_mut)` implementations
help: try using a raw pointer method instead; or if this reference is intentional, make it explicit
    |
220 |                     artist_state = &amp;mut (&amp;mut (*state_ptr)).artistbar.1;
    |                                         +++++             +

warning: `ytui_music` (bin &quot;ytui_music&quot;) generated 3 warnings
error: could not compile `ytui_music` (bin &quot;ytui_music&quot;) due to 3 previous errors; 3 warnings emitted</pre>
