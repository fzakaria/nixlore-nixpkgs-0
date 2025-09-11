From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Thu, 11 Sep 2025 16:33:39 +0000
Message-ID: <442049.rc2341706073@nixpkgs.nixlore.dev>
In-Reply-To: <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev> <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#discussion_r2341706073
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiomatch/package.nix b/pkgs/by-name/au/audiomatch/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  lib,
> +  python312Packages
> +}:
> +python312Packages.buildPythonPackage {
> +  version = "0.2.2";
> +  pname = "audiomatch";
> +  format = "wheel";
> +  src = builtins.fetchurl {

you can't use builtin Nix fetchers. the sources must only be fetched on build, not on eval. see `fetchFromGithub` for example
