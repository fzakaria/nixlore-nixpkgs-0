From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenshot: fix build on darwin
Date: Fri, 13 Nov 2026 22:02:35 +0000
Message-ID: <587660.rc4569151148@nixpkgs.nixlore.dev>
In-Reply-To: <587660.patch.62508b9e197b@nixpkgs.nixlore.dev>
References: <587660@nixpkgs.nixlore.dev> <587660.patch.62508b9e197b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587660#discussion_r4569151148
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libopenshot/package.nix b/pkgs/by-name/li/libopenshot/package.nix
> @@ -85,10 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  # Spherical metadata is not round-tripped when writing/reading with FFmpeg 8
> +  # Spherical metadata is not round-tripped when writing/reading with FFmpeg 8.
> +  # AudioDeviceManager expects a 44100 Hz default output device, which depends on the host.
>    ctestFlags = [
>      "--exclude-regex"
> -    "^SphericalMetadata"
> +    "^(SphericalMetadata|AudioDeviceManager)"

note: this also disables this test on Linux which may be undesirable.
