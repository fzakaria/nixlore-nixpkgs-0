From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Thu, 11 Sep 2025 23:30:51 +0000
Message-ID: <442049.rc2342574352@nixpkgs.nixlore.dev>
In-Reply-To: <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev> <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#discussion_r2342574352
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiomatch/package.nix b/pkgs/by-name/au/audiomatch/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  fetchurl,
> +  python313Packages
> +}:
> +python313Packages.buildPythonPackage {
> +  version = "0.2.2";
> +  pname = "audiomatch";
> +  format = "wheel";
> +  dependencies = [ chromaprint ];

Following the previous statement, since `chromaprint` is a Python package, and you already import them for Python 3.13, define the dependency as follows:
```suggestion
  dependencies = [ python313Packages.chromaprint ];
```
That said, the comment about its dependency (`m2r`) being broken holds.
