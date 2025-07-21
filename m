From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Mon, 21 Jul 2025 02:15:32 +0000
Message-ID: <425819.rc2218076858@nixpkgs.nixlore.dev>
In-Reply-To: <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2218076858
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  # Post-installation steps to install icons and set up the environment
> +  postInstall = ''
> +    # Copy    # Wrap binary with environment variables to let onyx load
> +    wrapProgram $out/bin/rapidraw \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
> +      --set ORT_STRATEGY "system" \
> +      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}" \
> +      --set ORT_DYLIB_PATH "${onnxruntime}/lib"

`dontWrapGApps = true`; and
```suggestion
      --set ORT_DYLIB_PATH "${onnxruntime}/lib" \
      ''${gappsWrapperArgs[@]}
```
