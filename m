From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlottie: build with meson
Date: Wed, 08 Oct 2025 08:40:20 +0000
Message-ID: <448814.c3380412403@nixpkgs.nixlore.dev>
In-Reply-To: <448814@nixpkgs.nixlore.dev>
References: <448814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448814#issuecomment-3380412403
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448814`
Commit: `ab01c588b514838c539400de10d560b7e58a6117`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- libsForQt5.rlottie-qml
- libsForQt5.rlottie-qml.dev
- lomiri.teleports
- paper-plane

  :white_check_mark: 3 packages built:

- lottieconverter
- nixpkgs-manual
- rlottie

---

Error logs: `x86_64-linux`

libsForQt5.rlottie-qml
<pre>-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:22 (find_package):
  By not providing &quot;Findrlottie.cmake&quot; in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by &quot;rlottie&quot;, but
  CMake did not find one.

  Could not find a package configuration file provided by &quot;rlottie&quot; with any
  of the following names:

    rlottieConfig.cmake
    rlottie-config.cmake

  Add the installation prefix of &quot;rlottie&quot; to CMAKE_PREFIX_PATH or set
  &quot;rlottie_DIR&quot; to a directory containing one of the above files.  If
  &quot;rlottie&quot; provides a separate development package or SDK, be sure it has
  been installed.

-- Configuring incomplete, errors occurred!</pre>

---

`libsForQt5.rlottie-qml` and `lomiri.teleports` I'll be fixing myself (#448838), `paper-plane` fails (so far, haven't checked how it tries to use `rlottie`) due to its `tdlib` complaining about CMake 4 not being compatible with it anymore.

I think this is fine.
