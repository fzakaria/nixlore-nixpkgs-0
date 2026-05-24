From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] darwin.sourceRelease: 26.3 -> 26.4
Date: Sun, 24 May 2026 18:28:03 +0000
Message-ID: <518245.rc3295116736@nixpkgs.nixlore.dev>
In-Reply-To: <518245.patch.11e163499726@nixpkgs.nixlore.dev>
References: <518245@nixpkgs.nixlore.dev> <518245.patch.11e163499726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518245#discussion_r3295116736
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix b/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
> @@ -23,8 +22,12 @@ let
> [...]
>        substituteInPlace "$out/include/mach-o/dyld_priv.h" \
> -        --replace-fail ', bridgeos(3.0)' "" \
> -        --replace-fail '//@VERSION_DEFS@' 'const dyld_build_version_t dyld_2024_SU_E_os_versions = { 1 /* macOS */, 150400 };'
> +        --replace-fail ', bridgeos(3.0)' ""
> +
> +      cat <<EOF > "$out/include/mach-o/dyld_version_defines.h"
> +      #pragma once
> +      const dyld_build_version_t dyld_2024_SU_E_os_versions = { 1 /* macOS */, 150400 };

Is this still the right version?
