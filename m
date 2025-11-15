From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine
Date: Sat, 15 Nov 2025 11:02:16 +0000
Message-ID: <461545.c3536343836@nixpkgs.nixlore.dev>
In-Reply-To: <461545@nixpkgs.nixlore.dev>
References: <461545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461545#issuecomment-3536343836
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error. The failure to build qtwebengine-5.15.19 causes the build of stremio-shell-4.4.168 (part of stremio package) to fail as well.
```
error: Cannot build '
/nix/store/2mylz7cjfxnc27xhgfwjzfvlyn4j7h9k-qtwebengine-5.15.19.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/bsacbbnvijygdk721wwf89apqjxq553r-qtwebengine-5.15.19
         /nix/store/rj52gxpagfi8zwmp55vdb7ykah9d3psb-qtwebengine-5.15.19-bin
         /nix/store/rn75r5aykrx8chf6khap2iqandf15xgd-qtwebengine-5.15.19-dev
       Last 25 log lines:
       >   546 |         case FF_PROFILE_VP9_2:
       >       |              ^~~~~~~~~~~~~~~~
       >       |              AV_PROFILE_VP9_2
       > ../../3rdparty/chromium/media/ffmpeg/ffmpeg_common.cc:549:14: error: 'FF_PROFILE_VP9_3' was not declared in this scope; did you mean 'AV_PROFILE_VP9_3'?
       >   549 |         case FF_PROFILE_VP9_3:
       >       |              ^~~~~~~~~~~~~~~~
       >       |              AV_PROFILE_VP9_3
       > ../../3rdparty/chromium/media/ffmpeg/ffmpeg_common.cc:648:15: error: 'const AVStream' {aka 'const struct AVStream'} has no member named 'nb_side_data'
       >   648 |   if (stream->nb_side_data) {
       >       |               ^~~~~~~~~~~~
       > ../../3rdparty/chromium/media/ffmpeg/ffmpeg_common.cc:649:33: error: 'const AVStream' {aka 'const struct AVStream'} has no member named 'nb_side_data'
       >   649 |     for (int i = 0; i < stream->nb_side_data; ++i) {
       >       |                                 ^~~~~~~~~~~~
       > ../../3rdparty/chromium/media/ffmpeg/ffmpeg_common.cc:650:44: error: 'const AVStream' {aka 'const struct AVStream'} has no member named 'side_data'
       >   650 |       AVPacketSideData side_data = stream->side_data[i];
       >       |                                            ^~~~~~~~~
       > [10312/24855] CXX obj/third_party/webrtc/pc/peerconnection/peer_connection.oKross_origin_embedder_policy.om_traits.ot):target)
       > ninja: build stopped: subcommand failed.
       > make[3]: *** [Makefile.gn_run:372: run_ninja] Error 1
       > make[3]: Leaving directory '/build/source/src/core'
       > make[2]: *** [Makefile:82: sub-gn_run-pro-make_first] Error 2
       > make[2]: Leaving directory '/build/source/src/core'
       > make[1]: *** [Makefile:80: sub-core-make_first] Error 2
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:49: sub-src-make_first] Error 2
       For full logs, run:
         nix log /nix/store/2mylz7cjfxnc27xhgfwjzfvlyn4j7h9k-qtwebengine-5.15.19.drv
error: Cannot build '/nix/store/652a2w0n36740z72g1kdabr36mppm3aj-stremio-shell-4.4.168.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mpjm9j58lrzm5mnhxw688sq6yxbmi3zd-stremio-shell-4.4.168
```
Here is the maintainer for stremio:
```
⋉ nix eval --impure --json --expr '(import <nixpkgs> {}).stremio.meta.maintainers'
[
  {
    "email": "<removed here>",
    "github": "griffi-gh",
    "githubId": 45996170,
    "matrix": "@voxel:nyanbinary.rs",
    "name": "Luna Prasol"
  }
]
```
And in https://search.nixos.org/packages?channel=unstable&show=stremio&query=stremio-shell

it also says Maintainers
@griffi-gh

So I suggest adding @griffi-gh in the "notify maintainer" section
