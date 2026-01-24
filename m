From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 24 Jan 2026 00:09:40 +0000
Message-ID: <473267.rc2723234641@nixpkgs.nixlore.dev>
In-Reply-To: <473267.rc2712573319@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.rc2712573319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2723234641
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -139,17 +143,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    # Help openxr-loader find this runtime
>    setupHook = writeText "setup-hook" ''
>      export XDG_CONFIG_DIRS=@out@/etc/xdg''${XDG_CONFIG_DIRS:+:''${XDG_CONFIG_DIRS}}
>    '';
>  
> +  # While it seems like you could use stdenv.hostPlatform.parsed.cpu.arch for the next variable, you can't, as this always sets the correct host CPU, even if you're using i686 packages on x86_64
> +  # This may not be correct on every CPU architecture as per, https://registry.khronos.org/OpenXR/specs/1.1/loader.html#architecture-identifiers

Note that the list of supported platforms is quite limited. Perhaps we can just list them all: https://github.com/KhronosGroup/OpenXR-SDK/blob/c15d38cb4bb10a5b7e075f74493ff13896e2597a/src/common/platform_utils.hpp#L40-L78
