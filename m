From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 21 Apr 2026 01:07:46 +0000
Message-ID: <506150.rc3114469293@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.009fb06992a8@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.009fb06992a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3114469293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # NOTE: Sandboxed binary can't run on Linux hosts during build.
> +  # However, it will work on non-NixOS Linux after installation.
> +  # Use `pkgs.mpm` on NixOS and/or if you need `versionCheckHook` enabled
> +  doInstallCheck = stdenvNoCC.hostPlatform.isDarwin;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {

meta is always oredered last in mkDerivation.
