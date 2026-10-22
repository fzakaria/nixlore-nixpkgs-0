From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv5: init at 5.0.0
Date: Thu, 22 Oct 2026 17:57:06 +0000
Message-ID: <577479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577479
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/opencv/opencv/releases/tag/5.0.0
Migration guide: https://github.com/opencv/opencv/wiki/OpenCV-4-to-5-migration

New attribute next to `opencv4`; `opencv` keeps pointing to `opencv4`, since
5.x is not API compatible and has ~170 users of opencv4.
It lives in `pkgs/by-name/op/opencv5` with `strictDeps` and
`__structuredAttrs`, so the LTO default and python3Packages moved into the
file.

Differences from 4.x.nix:
- G-API (and its ADE download) moved to opencv_contrib.
- imgproc builds the WenQuanYi "uni" font in (`WITH_UNIFONT`, on by default
  and verified), fetched from vpisarev/opencv_3rdparty like upstream does.
- OpenEXR: upstream only uses `find_package(OpenEXR 3)` now and the vendored
  copy is gone, so the patch is not needed.
- Installs as opencv5 (`include/opencv5`, `lib/cmake/opencv5`, `opencv5.pc`).
- dnn: backport opencv/opencv@f7ad231 ("remove Caffe protobuf leftovers, fix
  external protobuf builds"); 5.0.0 doesn't build with PROTOBUF_UPDATE_FILES
  and the system protobuf without it. fetchpatch applies its renames to the
  old files, so postPatch moves them.
- CUDA: marked broken for now, the cuda_opt_flow patch doesn't apply yet.

Tested on x86_64-linux: `opencv5` and `opencv5.tests.pythonEnabled` build;
`import cv2` works (dnn, gapi, sfm present); a small C++ program against
`opencv5.pc` draws with the built-in "uni" font and round-trips a PNG; the
upstream accuracy tests of core, imgproc, imgcodecs, features, flann, photo,
video and dnn pass with opencv_extra 5.0.0 testdata (only
`Samples.findFile` fails, because OPENCV_SAMPLES_DATA_PATH wasn't set).

Assisted-by: Claude Code (claude-opus-5-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577479
base-commit: 31570cf2682236fd41d6cd0ed6a955d505cb0c3c
