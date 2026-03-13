From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:00:12 +0000
Message-ID: <499700.rc2934128420@nixpkgs.nixlore.dev>
In-Reply-To: <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev> <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#discussion_r2934128420
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
> @@ -39,6 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      substituteInPlace src/CMakeLists.txt \
>        --replace-fail 'qt_add_lupdate(TS_FILES ''${TRANSLATIONS} SOURCE_TARGETS ''${PROJECT_NAME} OPTIONS -no-obsolete -locations none)' ""
> +
> +    substituteInPlace src/mac/PlatformPackaging.cmake \
> +      --replace-fail 'COMMAND "''${MACDEPLOYQT}" "''${APP_BUNDLE_PATH}" -qmldir="''${CMAKE_CURRENT_SOURCE_DIR}" -always-overwrite' \
> +                     'COMMAND ''${CMAKE_COMMAND} -E echo "Skipping macdeployqt under Nix"'
> +
> +    sed -i "/name 'objects-\\*'/c\\    COMMAND /bin/sh -c \":\"" src/mac/PlatformPackaging.cmake

The Darwin-specific patching of `src/mac/PlatformPackaging.cmake` is currently executed unconditionally in `postPatch`. This makes Linux builds depend on macOS-only file contents staying stable, increasing update/maintenance churn. Consider guarding the `src/mac/…` substitutions with `lib.optionalString stdenv.hostPlatform.isDarwin` (keeping the Linux-relevant substitutions unconditional).

Also, the `sed -i` edit won’t fail if the pattern disappears upstream, so the build can silently drift until later. Prefer `substituteInPlace --replace-fail` (or an explicit `grep -q` assertion) so CI fails at the patch step if the expected line isn’t present.
