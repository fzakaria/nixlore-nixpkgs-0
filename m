From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tev: 1.29 -> 2.5.2
Date: Tue, 12 Aug 2025 13:20:48 +0000
Message-ID: <428032.rc2269826902@nixpkgs.nixlore.dev>
In-Reply-To: <428032.patch.f0fb6a65cf3b@nixpkgs.nixlore.dev>
References: <428032@nixpkgs.nixlore.dev> <428032.patch.f0fb6a65cf3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428032#discussion_r2269826902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
> @@ -1,55 +1,78 @@
> [...]
> +      waylandLibPath = lib.makeLibraryPath [ wayland ];
> +    in
> +    ''
> +      substituteInPlace ./dependencies/nanogui/ext/glfw/src/wl_init.c \
> +        --replace-fail "libwayland-client.so" "${waylandLibPath}/libwayland-client.so" \
> +        --replace-fail "libwayland-cursor.so" "${waylandLibPath}/libwayland-cursor.so" \
> +        --replace-fail "libwayland-egl.so" "${waylandLibPath}/libwayland-egl.so" \
> +        --replace-fail "libxkbcommon.so" "${lib.makeLibraryPath [ libxkbcommon ]}/libxkbcommon.so"

```suggestion
        --replace-fail "libxkbcommon.so" "${lib.getLib libxkbcommon}/lib/libxkbcommon.so"
```
