From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: 2.0.3 -> 2.0.3-unstable-2025-09-15 and fix build with cmake 4
Date: Fri, 10 Oct 2025 16:30:46 +0000
Message-ID: <450710.rc2421144511@nixpkgs.nixlore.dev>
In-Reply-To: <450710.patch.8f7a3ecc57b7@nixpkgs.nixlore.dev>
References: <450710@nixpkgs.nixlore.dev> <450710.patch.8f7a3ecc57b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450710#discussion_r2421144511
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/LAStools/package.nix b/pkgs/by-name/la/LAStools/package.nix
> @@ -5,15 +5,15 @@
> [...]
> +  version = "2.0.3-unstable-2025-09-15";
>  
>    src = fetchFromGitHub {
>      owner = "LAStools";
>      repo = "LAStools";
> -    rev = "v${version}";
> -    sha256 = "sha256-IyZjM8YvIVB0VPNuEhmHHw7EuKw5RanB2qhCnBD1fRY=";
> +    rev = "718f0032e14499a0fa54f6ecef483ab98a6da286";

No, let's stay on a released version please. Let's use `fetchPatch` with [this URL](https://patch-diff.githubusercontent.com/raw/LAStools/LAStools/pull/234.diff). I didn't test but it looks like the fix we want. 

In a comment, let's put a `# see https://patch-diff.githubusercontent.com/raw/LAStools/LAStools/pull/234`, and next time we update, we'll just have to remove that part.
