From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ggml: init at 0.9.5, python3Packages.ggml-python: init at 0.0.37
Date: Wed, 14 Jan 2026 23:59:09 +0000
Message-ID: <480066.rc2692482961@nixpkgs.nixlore.dev>
In-Reply-To: <480066.patch.3d694b826b22@nixpkgs.nixlore.dev>
References: <480066@nixpkgs.nixlore.dev> <480066.patch.3d694b826b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480066#discussion_r2692482961
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/ggml/package.nix b/pkgs/by-name/gg/ggml/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-lNrON8vKUJU7cxfpRKsVCIWqZj3xtkaf/Fv8zNZFN6o=";
> +  };
> +
> +  # The cmake package does not handle absolute CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR
> +  # correctly.
> +  # Tracking: https://github.com/NixOS/nixpkgs/issues/144170
> +  postPatch = ''
> +    substituteInPlace ggml.pc.in \

Hope hasPkgConfigModules can one day test for this.
