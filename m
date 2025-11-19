From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:43:47 +0000
Message-ID: <463237.rc2543165250@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2543117722@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2543117722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543165250
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    rev = "0154de9edd0b0a53bb5a8f674ed86a04ed213c17"; # version 0.0.1 commit hash
> +    sha256 = "sha256-X4ktTps48EKjWvzGxrBfShmHpOhKFtt47+LQGrV3cx8=";
> +    fetchSubmodules = true;
> +  };
> +
> +  postUnpack = ''
> +    rm -rf source/libraries/libnbtplusplus
> +    ln -s ${libnbtplusplus} source/libraries/libnbtplusplus

Hello,

I understand that my previous approach (manual submodule override and commit hash pinning) was non-standard for Nixpkgs, and I apologize for that.

However, the reason for my initial, non-standard choice was driven by a practical maintenance concern rather than just using a newer version: I am actively involved in maintaining the upstream libnbtplusplus repository as well.

    Stability: When I update the ProjT-Launcher package, I need absolute assurance that the build will use the exact, verified commit of libnbtplusplus that I know works. Relying on the vendored commit specified in the launcher's source or a potentially movable tag creates uncertainty.

    Control: By explicitly pinning and fetching the dependency, I ensure that if I push a critical bugfix to libnbtplusplus, I can immediately update this package's libnbtplusplus reference without waiting for the main ProjT-Launcher repository to update its internal vendored commit. This prevents the launcher from breaking during Nixpkgs updates.

The core motivation is long-term health and preventing the launcher from breaking.

That said, I recognize the importance of following Nixpkgs standards. I have adopted your suggestion to use rev = finalAttrs.version and fetchSubmodules = true; for the main source. This standard solution should achieve the necessary stability while adhering to the guidelines.

Thank you for helping me find the correct balance between maintenance needs and Nixpkgs compliance.
