From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tev: 1.29 -> 2.5.2
Date: Fri, 25 Jul 2025 07:23:35 +0000
Message-ID: <428032.rc2230363149@nixpkgs.nixlore.dev>
In-Reply-To: <428032.rc2229871789@nixpkgs.nixlore.dev>
References: <428032@nixpkgs.nixlore.dev> <428032.rc2229871789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428032#discussion_r2230363149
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

Ah, I think I understand. Just to make sure before I follow through, is this the right approach?
```nix
  postPatch = ''
    substituteInPlace ./dependencies/nanogui/ext/glfw/src/wl_init.c \
      --replace-fail "libwayland-client.so.0" "${lib.makeLibraryPath [wayland]}/libwayland-client.so.0" \
      --replace-fail "libxkbcommon.so.0" "${lib.makeLibraryPath [libxkbcommon]}/libxkbcommon.so.0"
  '';

```
