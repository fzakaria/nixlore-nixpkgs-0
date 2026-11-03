From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk_6_0: fix build with enableExperimental
Date: Tue, 03 Nov 2026 21:16:20 +0000
Message-ID: <572178.rc4460534581@nixpkgs.nixlore.dev>
In-Reply-To: <572178.rc4299073152@nixpkgs.nixlore.dev>
References: <572178@nixpkgs.nixlore.dev> <572178.rc4299073152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572178#discussion_r4460534581
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
> @@ -249,6 +256,10 @@ clangStdenv.mkDerivation (finalAttrs: {
>    postFixup = ''
>      # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
>      moveToOutput "share/doc" "$devdoc"
> +  ''
> +  # volk (USE_VULKAN) dlopen()s libvulkan.so.
> +  + lib.optionalString (enableExperimental && clangStdenv.hostPlatform.isLinux) ''
> +    patchelf --add-rpath ${lib.getLib vulkan-loader}/lib $out/lib/libwebkit*gtk-${abiVersion}.so
>    '';

Alright, sounds good to me. Thanks!
