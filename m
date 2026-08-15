From: "xDAN7" <xDAN7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-profiles: init at 1.4.357.0
Date: Sat, 15 Aug 2026 17:02:59 +0000
Message-ID: <553001.rc3789824803@nixpkgs.nixlore.dev>
In-Reply-To: <553001.patch.c22eb12443c8@nixpkgs.nixlore.dev>
References: <553001@nixpkgs.nixlore.dev> <553001.patch.c22eb12443c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553001#discussion_r3789824803
X-GitHub-Login: xDAN7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-profiles/package.nix b/pkgs/by-name/vu/vulkan-profiles/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +  postPatch = ''
> +    # 1. Let the venv see the Nix-provided Python packages instead of fetching its own
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail '-m venv "''${VENV_DIR}"' '-m venv --system-site-packages "''${VENV_DIR}"'
> +
> +    # 2. All requirements are already satisfied via --system-site-packages; avoid the network
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail '-m pip install --no-cache-dir' '-m pip install --no-cache-dir --no-index'

Can actually remove one unnecessary patch
```suggestion
  postPatch = ''
    # 1. Let the venv see the Nix-provided Python packages instead of fetching its own
    substituteInPlace CMakeLists.txt \
      --replace-fail '-m venv "''${VENV_DIR}"' '-m venv --system-site-packages "''${VENV_DIR}"'
```
