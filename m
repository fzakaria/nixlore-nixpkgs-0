From: "lykaz" <lykaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: 1.5.0 -> 1.5.1
Date: Mon, 16 Mar 2026 13:45:21 +0000
Message-ID: <498577.c4067777578@nixpkgs.nixlore.dev>
In-Reply-To: <498577@nixpkgs.nixlore.dev>
References: <498577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498577#issuecomment-4067777578
X-GitHub-Login: lykaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey! As reported by @lykaz, this crashes on darwin because `libonnxruntime.dylib` can't be found at runtime (no `LC_RPATH` set). The `postInstall` and `postFixup` phases only handle Linux currently.
> 
> Here's a fix that adds darwin support — uses `install_name_tool -add_rpath` to add the onnxruntime lib path, and wraps the binary with `ORT_STRATEGY`:
> 
> ```diff
> -  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> -    # Patch the .desktop file to set the Categories field
> -    sed -i '/^Categories=/c\Categories=Graphics;Photography' "$out/share/applications/RapidRAW.desktop"
> +  postInstall =
> +    lib.optionalString stdenv.hostPlatform.isLinux ''
> +      # Patch the .desktop file to set the Categories field
> +      sed -i '/^Categories=/c\Categories=Graphics;Photography' "$out/share/applications/RapidRAW.desktop"
>  
> -    # Ensure the resources directory exists before linking
> -    mkdir -p $out/lib/RapidRAW/resources
> +      # Ensure the resources directory exists before linking
> +      mkdir -p $out/lib/RapidRAW/resources
>  
> -    # link the .so file
> -    ln -sf ${onnxruntime}/lib/libonnxruntime.so $out/lib/RapidRAW/resources/libonnxruntime.so
> -  '';
> +      # link the .so file
> +      ln -sf ${onnxruntime}/lib/libonnxruntime.so $out/lib/RapidRAW/resources/libonnxruntime.so
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      # Add rpath for onnxruntime so the binary can find libonnxruntime.dylib at runtime
> +      install_name_tool -add_rpath "${onnxruntime}/lib" "$out/Applications/RapidRAW.app/Contents/MacOS/rapidraw"
> +    '';
>  
> -  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> -    wrapGApp $out/bin/rapidraw \
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
> -      --set ORT_STRATEGY "system"
> -  '';
> +  postFixup =
> +    lib.optionalString stdenv.hostPlatform.isLinux ''
> +      wrapGApp $out/bin/rapidraw \
> +        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
> +        --set ORT_STRATEGY "system"
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      wrapGApp "$out/Applications/RapidRAW.app/Contents/MacOS/rapidraw" \
> +        --set ORT_STRATEGY "system"
> +    '';
> ```
> 
> Built and tested on aarch64-darwin — app launches without the `DYLD` / `no LC_RPATH's found` crash.

🫶
