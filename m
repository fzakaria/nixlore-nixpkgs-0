From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Thu, 26 Mar 2026 15:33:59 +0000
Message-ID: <503470.rc2995861703@nixpkgs.nixlore.dev>
In-Reply-To: <503470.rc2991516081@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.rc2991516081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2995861703
X-GitHub-Login: Mynacol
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

That's a valid point. Depending on the concrete changes between library versions, this very much could be fingerprintable...
