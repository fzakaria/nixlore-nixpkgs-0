From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stopit: fix build
Date: Thu, 16 Jul 2026 17:25:53 +0000
Message-ID: <541858.rc3597577753@nixpkgs.nixlore.dev>
In-Reply-To: <541858.rc3587744176@nixpkgs.nixlore.dev>
References: <541858@nixpkgs.nixlore.dev> <541858.rc3587744176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541858#discussion_r3597577753
X-GitHub-Login: veprbl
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

Sure, we could pick just the two commits. My understanding is that GitHub would store those diffs indefinitely.
