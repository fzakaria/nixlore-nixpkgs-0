From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 22:48:53 +0000
Message-ID: <503470.rc2991516081@nixpkgs.nixlore.dev>
In-Reply-To: <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2991516081
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    binaryName = "mullvad-browser";
> +    branding = "browser/branding/mb-release";
> +
> +    extraPostPatch = ''
> +      export BASEBROWSER_VERSION=$(cat ${src}/browser/config/version.txt)
> +    '';
> +
> +    extraConfigureFlags = [

Do we need to be concerned about the `--with-system-foo` flags that `buildMozillaMach` passes? I don't know if library version differences are fingerprintable.

https://github.com/NixOS/nixpkgs/blob/dd4668290f96d8f97668a2364af2d9a69d01a743/pkgs/build-support/build-mozilla-mach/default.nix#L497-L508
