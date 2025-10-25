From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 2.1.0 -> 3.0.1
Date: Sat, 25 Oct 2025 09:27:28 +0000
Message-ID: <455317.rc2462688511@nixpkgs.nixlore.dev>
In-Reply-To: <455317.patch.716e2f892a25@nixpkgs.nixlore.dev>
References: <455317@nixpkgs.nixlore.dev> <455317.patch.716e2f892a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455317#discussion_r2462688511
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix b/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix
> @@ -1,34 +0,0 @@
> [...]
> -  inherit version src;
> -  sourceRoot = "${src.name}/coolercontrol-liqctld";
> -  format = "pyproject";
> -
> -  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> -
> -  propagatedBuildInputs = with python3.pkgs; [
> -    liquidctl

The refactoring and embedding of the liqctld service has removed all Python dependencies except `liquidctl` and command access to the `python3` Python CLI. `liquidctl` should ideally be a Python package dependency of `coolercontrold` now, and should show as being detected in the daemon's log output. This would align with previous package behavior and very likely what most users would expect.
