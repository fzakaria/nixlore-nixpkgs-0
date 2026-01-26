From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Mon, 26 Jan 2026 17:59:24 +0000
Message-ID: <444217.rc2728662756@nixpkgs.nixlore.dev>
In-Reply-To: <444217.rc2725538225@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.rc2725538225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2728662756
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +
> +    patches = [
> +      # Use libraries from nixpkgs instead of trying to download them
> +      (replaceVars ./dependencies.patch {
> +        fftwLib = fftwFloatStatic.out;
> +        fftwDev = fftwFloatStatic.dev;
> +        flint = flintStatic.out;
> +      })

It definitely should be possible to link against shared libraries instead of static libraries, but I am not familiar enough with Rust or C/C++ toolchains to expect to fix it without spending too much time.
