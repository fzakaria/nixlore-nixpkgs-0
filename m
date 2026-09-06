From: "uuxyz" <uuxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sun, 06 Sep 2026 03:39:02 +0000
Message-ID: <559941.rc3942846253@nixpkgs.nixlore.dev>
In-Reply-To: <559941.rc3941254389@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.rc3941254389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3942846253
X-GitHub-Login: uuxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    HOST_ARCH="${hostArch}"
> +    BGFX_ARCH="${bgfxArch}"
> +    WA_GO_ARCH="${waGoArch}"
> +    WA_LIB_ARCH="${waLibArch}"
> +    RUST_TARGET="${rustTarget}"
> +
> +    echo "=== [1/6] SDL2 ==="
> +    cd Source/3rdParty/SDL2

I investigated replacing the bundled components with nixpkgs packages.

The system libraries are already provided through nixpkgs inputs. However, Dora depends on a forked SDL2, a customized bgfx build, a curated Love subset, and a portable decoder-only Theora integration. The corresponding nixpkgs packages are not drop-in replacements for these components, so replacing them would change the expected build configuration and ABI.

I added a comment documenting this decision and kept the bundled components built from the source tree.
