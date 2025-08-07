From: "hendrikheil" <hendrikheil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bertopic: init at 0.17.3 + pyqtree, pylabeladjust, datamapplot
Date: Thu, 07 Aug 2025 11:07:37 +0000
Message-ID: <431406.rc2259944125@nixpkgs.nixlore.dev>
In-Reply-To: <431406.rc2257639359@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev> <431406.rc2257639359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406#discussion_r2259944125
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bertopic/default.nix b/pkgs/development/python-modules/bertopic/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  # pythonImportsCheck has no pre* hook, use checkPhase to workaround that.
> +  checkPhase = ''
> +    export NUMBA_CACHE_DIR="$(mktemp -d)"
> +  '';
> +
> +  pythonImportsCheck = [ "bertopic" ];
> +
> +  nativeCheckInputs = [

Fixed, also changed to fetching through github instead of pypi for some of the packages to be able to run tests properly
