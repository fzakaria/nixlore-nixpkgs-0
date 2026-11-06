From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Fri, 06 Nov 2026 10:56:48 +0000
Message-ID: <481455.rc4491677185@nixpkgs.nixlore.dev>
In-Reply-To: <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4491677185
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    patchelf $gui/bin/cfait-gui --add-rpath "${
> +      lib.makeLibraryPath [
> +        wayland
> +        libx11
> +        libxcursor
> +        libxi
> +        libxkbcommon
> +      ]

```suggestion
        libxkbcommon
        vulkan-loader
      ]
```
To support hardware acceleration with the GUI when compatible; tested locally.
It is `wgpu-hal`, which is used by `iced`, that does the `dlopen`.
