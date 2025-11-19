From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:17:49 +0000
Message-ID: <463237.rc2543094981@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2542982536@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2542982536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543094981
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "projtlauncher-unwrapped";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Project-Tick";
> +    repo = "ProjT-Launcher";
> +    rev = "0154de9edd0b0a53bb5a8f674ed86a04ed213c17"; # version 0.0.1 commit hash

If the issue is submodules, add `fetchSubmodules = true;` to the fetchFromGitHub function and regenerate the hash. Then the submodules will be fetched, and you can use a tag.
