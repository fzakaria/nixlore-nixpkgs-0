From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfprint-2-tod1-broadcom: 5.12.018 -> 5.15.285-5.15.010.0; libfprint-2-tod1-broadcom-cv3plus: init at 6.3.299-6.3.040.0
Date: Sun, 23 Nov 2025 16:06:47 +0000
Message-ID: <457679.rc2554176152@nixpkgs.nixlore.dev>
In-Reply-To: <457679.rc2553707321@nixpkgs.nixlore.dev>
References: <457679@nixpkgs.nixlore.dev> <457679.rc2553707321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457679#discussion_r2554176152
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    hash = "sha256-4JwoUuvskj8GqTUQpKBECCL+jkSfxpaukqRTTVTmSLk=";
> +    name = "${pname}-unpacked-${version}";
> +  };
> +
> +  wrapperLibName = "wrapper-lib.so";
> +  wrapperLibSource = "wrapper-lib.c";
> +
> +  # wraps `fopen()` for finding firmware files

Based on a quick look at other packages using it, `libredirect` needs to be used in combination with `makeWrapper`, which only works for executables. Here we need to patch an `.so` library.
