From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Sun, 05 Apr 2026 20:27:15 +0000
Message-ID: <504588.rc3037316684@nixpkgs.nixlore.dev>
In-Reply-To: <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r3037316684
X-GitHub-Login: yzhou216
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

Would it be better to use [`autoPatchelfHook`](https://ryantm.github.io/nixpkgs/hooks/autopatchelf/#setup-hook-autopatchelfhook)?
