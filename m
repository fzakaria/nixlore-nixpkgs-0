From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Thu, 25 Sep 2025 07:47:27 +0000
Message-ID: <445078.rc2378087799@nixpkgs.nixlore.dev>
In-Reply-To: <445078.patch.1376ce754f6f@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.patch.1376ce754f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2378087799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
> @@ -91,46 +86,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      substituteAll ${./meshlab.desktop} resources/linux/meshlab.desktop
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      substituteInPlace src/meshlab/CMakeLists.txt \
> +        --replace-fail "set_additional_settings_info_plist(" "# set_additional_settings_info_plist(" \
> +        --replace-fail "	TARGET meshlab" "#	TARGET meshlab" \
> +        --replace-fail "	FILE \''${MESHLAB_BUILD_DISTRIB_DIR}/meshlab.app/Contents/Info.plist)" \
> +                       "#	FILE \''${MESHLAB_BUILD_DISTRIB_DIR}/meshlab.app/Contents/Info.plist)"

This seems rather brittle. Why not patch it instead?
