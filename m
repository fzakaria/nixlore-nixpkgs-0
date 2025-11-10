From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: Allow building without windowing protocols
Date: Mon, 10 Nov 2025 11:02:44 +0000
Message-ID: <460307.r3442476243@nixpkgs.nixlore.dev>
In-Reply-To: <460307@nixpkgs.nixlore.dev>
References: <460307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460307#pullrequestreview-3442476243
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/libsdl-org/SDL/blob/f3d39815e7f0f80ae7aa2ec6e069f0679a4610cc/cmake/macros.cmake#L413-L415:
```cmake
if(UNIX AND NOT (ANDROID OR APPLE OR EMSCRIPTEN OR HAIKU OR RISCOS))
    if(NOT (HAVE_X11 OR HAVE_WAYLAND))
      if(NOT SDL_UNIX_CONSOLE_BUILD)
        message(FATAL_ERROR
          "SDL could not find X11 or Wayland development libraries on your system. "
          "This means SDL will not be able to create windows on a typical unix operating system. "
          "Most likely, this is not wanted."
          "\n"
          "On Linux, install the packages listed at "
          "https://wiki.libsdl.org/SDL3/README-linux#build-dependencies "
          "\n"
          "If you really don't need desktop windows, the documentation tells you how to skip this check. "
          "https://github.com/libsdl-org/SDL/blob/main/docs/README-cmake.md#cmake-fails-to-build-without-x11-or-wayland-support\n"
        )
      endif()
    endif()
  endif()
  ```

Makes sense to me. Is a bit of a wonky configuration to be running this, but does make sense.
The alternative to sending this through staging is to add the flag at the end optionally, then the default build wouldn't rebuild. I won't block on this though.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
