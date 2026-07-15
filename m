From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stopit: fix build
Date: Wed, 15 Jul 2026 14:58:48 +0000
Message-ID: <541858.rc3588358976@nixpkgs.nixlore.dev>
In-Reply-To: <541858.rc3587744176@nixpkgs.nixlore.dev>
References: <541858@nixpkgs.nixlore.dev> <541858.rc3587744176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541858#discussion_r3588358976
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stopit/default.nix b/pkgs/development/python-modules/stopit/default.nix
> @@ -6,29 +6,36 @@
> [...]
> -  propagatedBuildInputs = [
> +  build-system = [
>      setuptools # for pkg_resources
>    ];
>  
> +  patches = [
> +    # https://github.com/glenfant/stopit/pull/34
> +    ./import_lib.patch

No the content may differ when for example rebase happened. We can only vendor (or ask upstream to merge obviously) the patch.
