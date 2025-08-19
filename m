From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {bash-completion,util-linux}: fix `mount -t` tab completion
Date: Tue, 19 Aug 2025 06:29:23 +0000
Message-ID: <434773.rc2284236411@nixpkgs.nixlore.dev>
In-Reply-To: <434773.patch.1b4c8dc98856@nixpkgs.nixlore.dev>
References: <434773@nixpkgs.nixlore.dev> <434773.patch.1b4c8dc98856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434773#discussion_r2284236411
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-completion/package.nix b/pkgs/by-name/ba/bash-completion/package.nix
> @@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
>      hash = "sha256-M2m9XkGKdfuZCGOSWu1bQgOYrOuzIOxMAwaz6uI/EHo=";
>    };
>  
> +  postPatch = ''
> +    # fix `mount -t` tab completion
> +    substituteInPlace bash_completion \
> +      --replace-fail "/lib/modules" "/run/current-system/kernel-modules/lib/modules"

Should be booted-system
