From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] darwin.sourceRelease: 26.3 -> 26.4
Date: Sun, 24 May 2026 18:47:03 +0000
Message-ID: <518245.rc3295138919@nixpkgs.nixlore.dev>
In-Reply-To: <518245.rc3295116736@nixpkgs.nixlore.dev>
References: <518245@nixpkgs.nixlore.dev> <518245.rc3295116736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518245#discussion_r3295138919
X-GitHub-Login: reckenrode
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

That’s a constant for a specific version, so I wouldn’t expect it to change. The convention for this particular variable is the year refers to the release (e.g., 2024 is macOS 15, 2025 is macOS 26, etc), and the letter refers to the minor version (e.g., 2024_SU_A is 15.0, 2024_SU_B is 15.1, etc). 2024_SU_E is macOS 15.4.

It may be possible to get that header from AvailabilityVersions now, but that could complicate the bootstrap, and the DSL doesn’t appear to have been updated in a while (and actually has some deletions). I’d also have to update our package to install the new header, which I haven’t done.
