From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stepmania: update to 5.1.0-b2-unstable-2026-08-22 and add Darwin support
Date: Mon, 07 Sep 2026 04:40:38 +0000
Message-ID: <560435.c5565127085@nixpkgs.nixlore.dev>
In-Reply-To: <560435@nixpkgs.nixlore.dev>
References: <560435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560435#issuecomment-5565127085
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a configuration error, seemingly for missing libusb

```
stepmania-5.1.0-b2-unstable> -- Checking for module 'libpulse'
stepmania-5.1.0-b2-unstable> --   Found libpulse, version 17.0
stepmania-5.1.0-b2-unstable> CMake Warning (dev) at /nix/store/908kvhj55s5z7laavf4pddxrxl62rrgl-cmake-4.3.4/share/cmake-4.3/Modules/FindPackageHandleStandardArgs.cmake:493 (message):
stepmania-5.1.0-b2-unstable>   The package name passed to find_package_handle_standard_args() (PULSEAUDIO)
stepmania-5.1.0-b2-unstable>   does not match the name of the calling package (PulseAudio).  This can lead
stepmania-5.1.0-b2-unstable>   to problems in calling code that expects find_package() result variables
stepmania-5.1.0-b2-unstable>   (e.g., `_FOUND`) to follow a certain pattern.
stepmania-5.1.0-b2-unstable> Call Stack (most recent call first):
stepmania-5.1.0-b2-unstable>   CMake/Modules/FindPulseAudio.cmake:45 (find_package_handle_standard_args)
stepmania-5.1.0-b2-unstable>   StepmaniaCore.cmake:297 (find_package)
stepmania-5.1.0-b2-unstable>   CMakeLists.txt:5 (include)
stepmania-5.1.0-b2-unstable> This warning is for project developers.  Use -Wno-dev to suppress it.
stepmania-5.1.0-b2-unstable>
stepmania-5.1.0-b2-unstable> -- Found PULSEAUDIO: /nix/store/c2y9024sd02bvy6a64lf0hvl8lsfvw1m-libpulseaudio-17.0-dev/include
stepmania-5.1.0-b2-unstable> -- Found ALSA: /nix/store/gvgz0nm1mwj50k0xd2pr78bx9m5mjxvj-alsa-lib-1.2.16.1/lib/libasound.so (found version "1.2.16.1")
stepmania-5.1.0-b2-unstable> -- -- At least one sound library was found. Do not worry if any were not found at this stage.
stepmania-5.1.0-b2-unstable> -- Found OpenGL: /nix/store/rarvfpm927fcbd6b9p0crg09w9r3ywb3-libglvnd-1.7.0/lib/libOpenGL.so
stepmania-5.1.0-b2-unstable> -- Checking for module 'libusb'
stepmania-5.1.0-b2-unstable> --   No package 'libusb' found
stepmania-5.1.0-b2-unstable> -- LibUSB not found, try setting LibUSB_ROOT_DIR environment variable.
stepmania-5.1.0-b2-unstable> CMake Error at StepmaniaCore.cmake:344 (message):
stepmania-5.1.0-b2-unstable>   libusb was not found.
stepmania-5.1.0-b2-unstable> Call Stack (most recent call first):
stepmania-5.1.0-b2-unstable>   CMakeLists.txt:5 (include)
stepmania-5.1.0-b2-unstable>
stepmania-5.1.0-b2-unstable>
stepmania-5.1.0-b2-unstable> -- Configuring incomplete, errors occurred!
```
