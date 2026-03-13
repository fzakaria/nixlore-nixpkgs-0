From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:33:28 +0000
Message-ID: <499700.rc2934209509@nixpkgs.nixlore.dev>
In-Reply-To: <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev> <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#discussion_r2934209509
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
> @@ -20,114 +21,179 @@
> [...]
> +                       '        set(CMAKE_INTERPROCEDURAL_OPTIMIZATION FALSE)'
> +
> +      substituteInPlace src/mac/PlatformPackaging.cmake \
> +        --replace-fail 'COMMAND "''${MACDEPLOYQT}" "''${APP_BUNDLE_PATH}" -qmldir="''${CMAKE_CURRENT_SOURCE_DIR}" -always-overwrite' \
> +                       'COMMAND ''${CMAKE_COMMAND} -E echo "Skipping macdeployqt under Nix"'
> +
> +      grep -Fq "name 'objects-*'" src/mac/PlatformPackaging.cmake
> +      sed -i "/name 'objects-\\*'/c\\    COMMAND /bin/sh -c \":\"" src/mac/PlatformPackaging.cmake

The CMake command injected into `PlatformPackaging.cmake` hard-codes `/bin/sh`. In Nix builds it’s preferable to avoid relying on host filesystem paths; consider replacing this with a CMake-native no-op (e.g. `${CMAKE_COMMAND} -E true`) so the build stays fully toolchain-driven and more portable.
