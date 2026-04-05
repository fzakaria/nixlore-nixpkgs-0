From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Sun, 05 Apr 2026 21:37:12 +0000
Message-ID: <504588.rc3037386089@nixpkgs.nixlore.dev>
In-Reply-To: <504588.rc3037316684@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.rc3037316684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r3037386089
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    wrapProgram $out/bin/kasane \
> +      --prefix PATH : ${lib.makeBinPath [ kakoune ]}
> +  '';
> +
> +  # Vulkan, Wayland, and libxkbcommon are loaded via dlopen at runtime.
> +  # Add their paths after shrink-rpath so they are preserved.
> +  postFixup = lib.optionalString (withGui && stdenv.hostPlatform.isLinux) ''
> +    patchelf --add-rpath ${

autoPatchelfHook does have the advantage of build-time dependency validation. However, I'd prefer to keep the manual approach:

1. The [autoPatchelfHook documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/autopatchelf.section.md) describes it as a hook for packaging "proprietary software" (i.e. pre-built binaries). For source-built packages, manual `patchelf --add-rpath` is the dominant pattern.

2. Among comparable Rust GUI packages, alacritty, zed-editor, lapce, and sniffnet all use manual `patchelf --add-rpath`. Only rio uses autoPatchelfHook (and requires a `gcc-unwrapped` workaround as a result).

3. The manual approach targets `.kasane-wrapped` precisely, avoiding unnecessary scanning of the makeBinaryWrapper stub.

The current implementation follows the same pattern as zed-editor (`postFixup` + `--add-rpath`).
