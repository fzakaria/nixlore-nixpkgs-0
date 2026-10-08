From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Thu, 08 Oct 2026 22:08:00 +0000
Message-ID: <565611.rc4224629499@nixpkgs.nixlore.dev>
In-Reply-To: <565611.rc4115847326@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.rc4115847326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4224629499
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uvtools/package.nix b/pkgs/by-name/uv/uvtools/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    license = lib.licenses.agpl3Plus;
> +    mainProgram = "UVtools";
> +    maintainers = with lib.maintainers; [ kanagawamarcos ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    # build/platforms/*/libcvextern.so is a prebuilt native OpenCV wrapper

`nixpkgs-review` is now :white_check_mark: on both `x86_64-linux` and `aarch64-linux`.

Since there is a :x: above it, worth recording what that was: the first run failed on **both** platforms, and it caught a genuine impurity in my `emgucv` expression rather than anything to do with the vendored blob.

`cmake/modules/CheckPlatform.cmake` probes which distribution the *builder* runs — `cmake_host_system_information(... DISTRIB_ID)`, falling back to `lsb_release` and then `uname -a`. On an Ubuntu host that sets `IS_UBUNTU`, which turns the deliberately absent .NET SDK into a `FATAL_ERROR` at `CMakeLists.txt:256`. It also changes where the library is written, because `CheckTargetArch.cmake` derives `TARGET_ARCH_NAME` from the same variables. On NixOS neither happens, so this was not something I could reproduce locally — the build was reading the host instead of its inputs. The expression now disables that detection, with a comment explaining why.

Fixing it exposed a second, architecture-dependent problem: with the detection neutralised, `libcvextern.so` lands in `libs/` on x86_64 but in `libs/arm64/` on aarch64 (visible in the aarch64 log: `Linking CXX shared library /build/source/libs/arm64/libcvextern.so`). The check and install phases now look the artifacts up by name rather than assuming a path. Both points are written up in the PR description.

aarch64-linux is ticked in the checklist now: 117/117 tests and `auto-patchelf: 0 dependencies could not be satisfied` there as well, with the same five OpenCV modules built as on x86_64.
