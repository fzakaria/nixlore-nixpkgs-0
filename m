From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tev: 1.29 -> 2.5.2
Date: Fri, 25 Jul 2025 04:46:31 +0000
Message-ID: <428032.rc2230127361@nixpkgs.nixlore.dev>
In-Reply-To: <428032.rc2229871789@nixpkgs.nixlore.dev>
References: <428032@nixpkgs.nixlore.dev> <428032.rc2229871789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428032#discussion_r2230127361
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
> @@ -1,81 +1,92 @@
> [...]
> -  postInstall = ''
> +  postInstall = lib.optionalString stdenv.isLinux ''
>      wrapProgram $out/bin/tev \
>        "''${gappsWrapperArgs[@]}" \
> -      --prefix PATH ":" "${zenity}/bin"
> +      --prefix PATH ":" "${zenity}/bin" \
> +      --prefix LD_LIBRARY_PATH ":" "${
> +        lib.makeLibraryPath [

I'm afraid not. Here's what happens otherwise:
https://github.com/user-attachments/assets/0600a1cc-0627-4276-a239-24a7465f626a

I made sure to only include the 2 packages (`wayland` and `libxkbcommon`) that actually need to be in LD_LIBRARY_PATH. The cause is that GLFW (statically compiled dependency of tev) wants to dlopen those dependencies at runtime.

Can't use the nixpkg `glfw` either because tev uses it's own fork of GLFW for some of its features (like HDR rendering).
