From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk_6_0: fix build with enableExperimental
Date: Tue, 03 Nov 2026 20:06:10 +0000
Message-ID: <572178.rc4459851394@nixpkgs.nixlore.dev>
In-Reply-To: <572178.rc4299073152@nixpkgs.nixlore.dev>
References: <572178@nixpkgs.nixlore.dev> <572178.rc4299073152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572178#discussion_r4459851394
X-GitHub-Login: ilkecan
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

> Also, were you able to observe any specific issue when not patching?

The reason I added that was because I saw volk `dlopen` `libvulkan.so.1` and nothing in `RUNPATH` was providing it. That code path only runs with `WEBKIT_VULKAN_ENABLED=1` and even then I don't think anything in 2.54 uses Vulkan yet. In any case ...
 
> Can we fix this in vulkan-volk instead? Preferably at the source (volk.c).

I will open a separate PR that fix this on `vulkan-volk` side like you suggest.
