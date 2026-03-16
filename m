From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 07:42:35 +0000
Message-ID: <500215.rc2938662624@nixpkgs.nixlore.dev>
In-Reply-To: <500215.rc2938142305@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.rc2938142305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938662624
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/0001-all-patches.patch b/pkgs/by-name/de/depthai-core/0001-all-patches.patch
> @@ -0,0 +1,525 @@
> [...]
> +-        XLink
> +-    )
> ++    find_package(PkgConfig REQUIRED)
> ++    pkg_check_modules(LIBUSB REQUIRED IMPORTED_TARGET libusb-1.0)
> + endif()
> + set(BUILD_SHARED_LIBS "${_BUILD_SHARED_LIBS_SAVED}")
> + unset(_BUILD_SHARED_LIBS_SAVED)
> +-list(APPEND targets_to_export XLinkPublic)

I am not very experienced with CMake tbh, something similar to this was in the original PR and without this the package doesn't build.
