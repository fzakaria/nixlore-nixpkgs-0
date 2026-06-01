From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Mon, 01 Jun 2026 15:20:46 +0000
Message-ID: <521906.rc3335240134@nixpkgs.nixlore.dev>
In-Reply-To: <521906.rc3329360924@nixpkgs.nixlore.dev>
References: <521906@nixpkgs.nixlore.dev> <521906.rc3329360924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521906#discussion_r3335240134
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -216,6 +266,12 @@ stdenv'.mkDerivation (finalAttrs: {
>      (lib.cmakeFeature "UDEV_RULES_INSTALL_DIR" "lib/udev/rules.d")
>      (lib.cmakeFeature "SYSTEMD_USER_UNIT_INSTALL_DIR" "lib/systemd/user")
>      (lib.cmakeFeature "SYSTEMD_MODULES_LOAD_DIR" "lib/modules-load.d")
> +    # used in the generated systemd unit's ExecStart= line
> +    (lib.cmakeFeature "SUNSHINE_EXECUTABLE_PATH" "${placeholder "out"}/bin/sunshine")
> +    # avoid cmake's network download of the LizardByte/build-deps ffmpeg tarball
> +    (lib.cmakeFeature "FFMPEG_PREPARED_BINARIES" "${ffmpegPrebuilt}")

I assume it does, considering upstream builds Darwin x86 and aarch64 versions of their ffmpeg fork
