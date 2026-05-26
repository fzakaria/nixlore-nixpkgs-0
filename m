From: "reo101" <reo101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib: 5.5-unstable-2026-01-20 -> 6.0
Date: Tue, 26 May 2026 10:25:41 +0000
Message-ID: <517458.c4543376290@nixpkgs.nixlore.dev>
In-Reply-To: <517458@nixpkgs.nixlore.dev>
References: <517458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517458#issuecomment-4543376290
X-GitHub-Login: reo101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we enable `CUSTOMIZE_BUILD` by default, raylib 6.0's CMake logic also implicitly enables `SUPPORT_CUSTOM_FRAME_CONTROL`, which is otherwise disabled. That silently breaks normal raylib applications such as the `raylib-games` demos: they initialize successfully, but `EndDrawing()` no longer swaps buffers or polls events, so no window is (ever) presented.

I've added a `customFrameControlSupport` package argument, defaulting to `false`, so this can be toggled independently thus keeping raylib's normal game loop behavior by default.

I've also updated the CMake flags to use `lib.cmake{Bool,Feature}` helpers. I'll revert that refactor if it is not preferable.

While testing this I also bumped `raylib-games` to a newer upstream revision in a separate commit. I can split that into a separate PR if preferred.

Regarding the unconditional graphics inputs: `libGLU` and the X11 libraries (`libx11`, `libxrandr`) are still handled as before. I’m still unsure whether we should also add package arguments for selecting supported GLFW backends (`GLFW_BUILD_X11` / `GLFW_BUILD_WAYLAND`), but that seems like separate work from the 6.0 update.
