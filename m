From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint: modernize, update OctoPrint-FirmwareCheck version
Date: Sun, 20 Jul 2025 15:35:41 +0000
Message-ID: <426962.rc2217864288@nixpkgs.nixlore.dev>
In-Reply-To: <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
References: <426962@nixpkgs.nixlore.dev> <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426962#discussion_r2217864288
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
> @@ -175,33 +175,23 @@ let
> [...]
> -                )}
> -                setup.py
> -            '';
> +          pythonRemoveDeps = [
> +            "future" # does not work with python 3.13+
> +          ];
> +
> +          pythonRelaxDeps = [

`pythonRelaxDeps` esentially works like the custom `sed` script below
