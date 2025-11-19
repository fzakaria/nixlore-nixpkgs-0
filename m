From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:13:12 +0000
Message-ID: <463237.rc2543080981@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2542982536@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2542982536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543080981
X-GitHub-Login: YongDo-Hyun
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

Hello,

I've opted to use the specific commit hash (0154de9edd0b0a53bb5a8f674ed86a04ed213c17) for the main project instead of the tag (0.0.1).

When the source code is fetched using a tag (or when only files are extracted without the .git directory), the internal Git submodule references within the source tree become unusable. Attempting to run git submodule update --init on the extracted archive (which is what fetchFromGitHub fundamentally provides) results in a not a git repository error.

Since the build process relies on my custom override of the submodule (via postUnpack), and to avoid potential issues related to how the submodule metadata is handled when not pinned to a specific hash, I am keeping the main project pinned to its commit hash for stability.
