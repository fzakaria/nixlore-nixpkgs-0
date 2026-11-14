From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenshot: fix build on darwin
Date: Sat, 14 Nov 2026 11:10:36 +0000
Message-ID: <587660.rc4573248509@nixpkgs.nixlore.dev>
In-Reply-To: <587660.rc4569151148@nixpkgs.nixlore.dev>
References: <587660@nixpkgs.nixlore.dev> <587660.rc4569151148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587660#discussion_r4573248509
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

By the way it is written - seems like so.

I've created an issue in the upstream: https://github.com/OpenShot/libopenshot/issues/1142

Let's merge this as is.
