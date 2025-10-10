From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skytemple, armips: fix compilation and remove indirectly vulnerable webkitgtk_4_0
Date: Fri, 10 Oct 2025 17:15:25 +0000
Message-ID: <449192.rc2421311254@nixpkgs.nixlore.dev>
In-Reply-To: <449192.rc2417721132@nixpkgs.nixlore.dev>
References: <449192@nixpkgs.nixlore.dev> <449192.rc2417721132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449192#discussion_r2421311254
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/explorerscript/default.nix b/pkgs/development/python-modules/explorerscript/default.nix
> @@ -28,7 +28,8 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail "scikit-build-core>=0.10.7, < 0.11" "scikit-build-core"
> +      --replace-fail "scikit-build-core>=0.10.7, < 0.11" "scikit-build-core" \
> +      --replace-fail "pybind11>=2.13.6, < 2.14" "pybind11"

Good trick (thought a bit nit-picky in my opinion). I’ll keep that in mind.
