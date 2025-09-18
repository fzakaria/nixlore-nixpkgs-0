From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Plasma 6.5
Date: Thu, 18 Sep 2025 18:01:48 +0000
Message-ID: <444055.c3308851882@nixpkgs.nixlore.dev>
In-Reply-To: <444055@nixpkgs.nixlore.dev>
References: <444055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444055#issuecomment-3308851882
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* this breaks fcitx-configtool (it's fine on nixos-unstable and the last relevant looking update I see in the log is from August 3, which is a lot older than current nixos-unstable):
```
error: builder for '/nix/store/2lxr31jjv2qnqab5i7xdwck0lw09n3l5-fcitx5-configtool-5.1.10.drv' failed with exit code 1;
       last 25 log lines:
       > -- Looking for shmat - found
       > -- Found Gettext: /nix/store/b2jdp6hfygj6mxndszl0yyczprm1h8b3-gettext-0.25.1/bin/msgmerge (found version "0.25.1")
       > -- Found XKBCommon_XKBCommon: /nix/store/q90008wvsnvg7jyg9n2gyq2nq2il1q5c-libxkbcommon-1.11.0/lib/libxkbcommon.so (found version "1.11.0")
       > -- Found XKBCommon: /nix/store/q90008wvsnvg7jyg9n2gyq2nq2il1q5c-libxkbcommon-1.11.0/lib/libxkbcommon.so (found version "1.11.0") found components: XKBCommon
       > -- Found OpenMP_C: -fopenmp (found version "4.5")
       > -- Found OpenMP_CXX: -fopenmp (found version "4.5")
       > -- Found OpenMP: TRUE (found version "4.5")
       > CMake Error at CMakeLists.txt:59 (find_package):
       >   By not providing "FindKF6KCMUtils.cmake" in CMAKE_MODULE_PATH this project
       >   has asked CMake to find a package configuration file provided by
       >   "KF6KCMUtils", but CMake did not find one.
       >
       >   Could not find a package configuration file provided by "KF6KCMUtils" with
       >   any of the following names:
       >
       >     KF6KCMUtilsConfig.cmake
       >     kf6kcmutils-config.cmake
       >
       >   Add the installation prefix of "KF6KCMUtils" to CMAKE_PREFIX_PATH or set
       >   "KF6KCMUtils_DIR" to a directory containing one of the above files.  If
       >   "KF6KCMUtils" provides a separate development package or SDK, be sure it
       >   has been installed.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/2lxr31jjv2qnqab5i7xdwck0lw09n3l5-fcitx5-configtool-5.1.10.drv
error: 1 dependencies of derivation '/nix/store/hyjbdvjcrrv2g6fnig5wmpavi45mxqb7-fcitx5-with-addons-5.1.14.drv' failed to build
```
