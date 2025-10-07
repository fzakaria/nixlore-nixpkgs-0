From: "dixls" <dixls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ctranslate2: Fails to build on nixos-unstable due to CMake version incompatibility
Date: Tue, 07 Oct 2025 22:05:10 +0000
Message-ID: <449671.c3378858692@nixpkgs.nixlore.dev>
In-Reply-To: <449671@nixpkgs.nixlore.dev>
References: <449671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449671#issuecomment-3378858692
X-GitHub-Login: dixls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error too, for me looks like a dependency of the Immich machine learning service
```
error: Cannot build '/nix/store/1algv8wr7ck6lfxzpv95ixrygsc3pg8c-mxnet-1.9.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cgcdhq0k40d1aqrin94y0gnhiyxqijla-mxnet-1.9.1
       Last 25 log lines:
       > -- Found OpenMP_C: -fopenmp (found version "4.5")
       > -- Found OpenMP_CXX: -fopenmp (found version "4.5")
       > -- Found OpenMP: TRUE (found version "4.5")
       > -- Found OpenBLAS libraries: /nix/store/r5q7fl1bx3n2yph9n0yxrgnxqg6spzac-openblas-0.3.30/lib/libopenblas.so
       > -- Found OpenBLAS include: /nix/store/9fmqc72racfzk4ay807iaakg3ahpc4a4-openblas-0.3.30-dev/include
       > -- Found OpenCV: / (found version "4.12.0") found components: core highgui imgproc imgcodecs
       > -- OpenCV 4.12.0 found (/nix/store/7gdfa67xsagfz46dabr2arv9x0m2vdwm-opencv-4.12.0/lib/cmake/opencv4)
       > --  OpenCV_LIBS=opencv_core;opencv_highgui;opencv_imgproc;opencv_imgcodecs
       > USE_LAPACK is ON
       > CMake Warning at 3rdparty/googletest/googletest/CMakeLists.txt:47 (project):
       >   VERSION keyword not followed by a value or was followed by a value that
       >   expanded to nothing.
       >
       >
       > CMake Error at 3rdparty/googletest/googletest/CMakeLists.txt:49 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/1algv8wr7ck6lfxzpv95ixrygsc3pg8c-mxnet-1.9.1.drv
error: Cannot build '/nix/store/3f0k8aaahz3mkp9jxz789c45a5a99hwd-python3.13-mxnet-1.9.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bps6mqkgk7ywmn2sj9clcixazakds370-python3.13-mxnet-1.9.1
         /nix/store/xvifa6k6883qd4jamcbl4h9264y5sr7z-python3.13-mxnet-1.9.1-dist
error: Cannot build '/nix/store/mm8fi5zqnh4gg06lc1sq5pvjwlf8kasr-immich-machine-learning-2.0.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/93lr2wlkbd2qf09l4l3ka5zwcwmzcp8c-immich-machine-learning-2.0.1
         /nix/store/pg32s9lxal29rvnvfkpd90rwf2jcn5gz-immich-machine-learning-2.0.1-dist
error: Cannot build '/nix/store/95x0ls7fhn52ncliylymw0zpkjxc8b4i-unit-immich-machine-learning.service.drv'.
       Reason: 1 dependency failed.
```
